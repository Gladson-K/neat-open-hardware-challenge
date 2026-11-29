#!/usr/bin/env python3
"""Run a command of a submission in a sandbox (Linux Landlock, seccomp and resource limits; RULES.md, section 8): the
organisers' machine runs the code of the submissions, the training pipeline and the simulations of their Verilog, and
the sandbox limits that code to the paths it needs.

USAGE and HELP below give the options. What the command and its children can do:
* Files. Read and execute the system directories (/usr, /bin, /sbin, /lib*, /etc, /opt, /sys), /proc and the --ro paths;
  write the --rw paths, the home directory and the temporary directory. HOME is --home, else the temporary directory;
  TMPDIR is --tmp, else a new private directory in the caller's TMPDIR (/tmp when it is not set), removed after the
  command. Of /dev, only null, zero, random and urandom: no /dev/shm, which every process of the user shares.
* The GPU (--gpu; evaluate/regenerate.sh gives it to every pipeline, also to one that uses only the CPU). The GPU's
  device files (/dev/nvidia*), and write access to the files of /proc: CUDA names its threads in
  /proc/self/task/*/comm and fails without it. Landlock cannot limit that to the command's own processes, so such a
  step can also write these files of the user's other processes: oom_score_adj (which process the kernel kills first
  when memory runs out), autogroup (the nice value, so the CPU priority, of their scheduling group), coredump_filter
  (what a core dump holds) and clear_refs (their pages' reference bits). Their memory, environment and names stay out
  of reach. Without --gpu, /proc is read-only.
* File metadata. Landlock does not control it: chmod, chown, utime and the extended-attribute calls return success
  without effect, so that programs which copy file modes keep working.
* Network and services. A seccomp filter refuses every socket but netlink sockets and unix sequenced-packet sockets: no
  network (TCP, UDP and raw sockets alike) and no unix stream or datagram socket, through which a process could ask a
  service outside the sandbox, such as the user's systemd over D-Bus, to run a command for it. CUDA needs the
  sequenced-packet kind; on a usual Linux system the only service that listens on one is udev's, which only root may
  use.
  Pipes and connected pairs of unix sockets (socketpair) still work. The filter also refuses io_uring, which opens
  sockets of its own, the ioctls that type into a terminal (TIOCSTI, TIOCLINUX) and the kernel keyrings. Landlock
  denies TCP as well, and abstract unix sockets and signals to processes outside the sandbox.
* Other processes. The priority, CPU affinity, scheduling class and resource limits can be changed only for the calling
  process itself (pid 0), not for the user's other processes (with --gpu, apart from their autogroup, above).
* Environment. Only PATH, LANG, LANGUAGE, LC_*, TZ, USER, LOGNAME, NEAT_PYTHON, the thread counts (NEAT_THREADS,
  OMP_NUM_THREADS, MKL_NUM_THREADS, OPENBLAS_NUM_THREADS) and CUDA_VISIBLE_DEVICES, CUDA_DEVICE_ORDER and
  LD_LIBRARY_PATH are passed on, besides HOME and TMPDIR. Standard input is /dev/null, and no file descriptor beyond
  1 and 2 is inherited.
* Processes. sandbox.py stays the parent of the command and adopts its orphans (a child subreaper): when the command
  ends, every process it left behind, detached ones included, is killed. SIGINT, SIGTERM and SIGHUP go to the command.
* Sizes. A file may grow to at most --max-file-gb GB (default 16; RLIMIT_FSIZE). The writable paths together may hold
  at most --max-gb GB (default 64) and --max-files files, folders and links (default one million); every file system
  they lie on must keep --min-free-gb GB and --min-free-inodes inodes free, so that the machine and its other users
  can go on working: by default 20 GB and one million inodes with NEAT_SANDBOX=required (the organisers' runs), and
  2 GB and 100 000 inodes otherwise, so that a small disk or a small /tmp at home suffices. While the command runs,
  sandbox.py checks the free space and inodes every 5 seconds (two statvfs calls) and walks the writable paths every
  minute, a walk that stops once it has counted more than --max-files entries; past a limit it stops the command, every
  process of it as when it ends, says why (which disk is short, and for the temporary directory that TMPDIR moves it)
  and fails. After the command it checks the writable paths again.
Not covered: CPU time and memory (left to the system that runs the command), what a command writes between two
checks, reads of /proc and /sys (for example the command lines of other processes), and anything a process can do with
the files it may read or write.

The sandbox needs no privileges: Linux 5.13 or later with Landlock enabled, on x86_64 (Landlock's TCP rule needs 6.7,
the scoping of signals and abstract sockets 6.12). NEAT_SANDBOX: "auto" (default) runs the command without Landlock and
seccomp, after a warning, where Landlock is missing; "required" (evaluate/submit.sh, the organisers' runs) fails
instead; "off" runs the command as it is, with the caller's environment.
"""
import ctypes
import glob
import os
import resource
import select
import shutil
import signal
import struct
import sys
import tempfile
import time

SYS_CREATE_RULESET, SYS_ADD_RULE, SYS_RESTRICT_SELF = 444, 445, 446      # x86_64 system call numbers
RULE_PATH_BENEATH = 1
PR_SET_NO_NEW_PRIVS, PR_SET_CHILD_SUBREAPER = 38, 36
EXECUTE, WRITE_FILE, READ_FILE, READ_DIR = 1, 2, 4, 8
FS_ABI1 = (1 << 13) - 1                  # every file-system right of ABI 1 (execute ... make symlink)
REFER, TRUNCATE, IOCTL_DEV = 1 << 13, 1 << 14, 1 << 15
FILE_RIGHTS = EXECUTE | WRITE_FILE | READ_FILE | TRUNCATE | IOCTL_DEV   # the rights a rule on a file may carry
READ_ONLY = EXECUTE | READ_FILE | READ_DIR
SYSTEM_READ_ONLY = ("/usr", "/bin", "/sbin", "/lib", "/lib32", "/lib64", "/etc", "/opt", "/sys", "/proc")
DEVICES = ("/dev/null", "/dev/zero", "/dev/random", "/dev/urandom")
GPU_DEVICES = "/dev/nvidia*"
PROC_WRITE = WRITE_FILE | TRUNCATE                       # --gpu: CUDA writes the names of its threads
ENVIRONMENT = ("PATH", "LANG", "LANGUAGE", "TZ", "USER", "LOGNAME", "NEAT_PYTHON", "NEAT_THREADS", "OMP_NUM_THREADS",
               "MKL_NUM_THREADS", "OPENBLAS_NUM_THREADS", "CUDA_VISIBLE_DEVICES", "CUDA_DEVICE_ORDER",
               "LD_LIBRARY_PATH")
MAX_FILE_GB = 16.0                      # default RLIMIT_FSIZE
MAX_GB = 64.0                           # default limit of what the writable paths hold
MAX_FILES = 10**6                       # default limit of their files, folders and links
MIN_FREE = {"required": (20.0, 10**6),  # default free GB and inodes that every file system of the writable paths
            "home": (2.0, 10**5)}       # keeps: in the organisers' runs (NEAT_SANDBOX=required), and otherwise
FREE_CHECK_S, WALK_S = 5, 60            # free space and inodes every 5 seconds, the walk of the paths every minute
OPTIONS = ("--ro", "--rw", "--home", "--tmp", "--max-gb", "--max-file-gb", "--max-files", "--min-free-gb",
           "--min-free-inodes")                                 # each with a value
USAGE = """usage: sandbox.py [--ro PATH]... [--rw PATH]... [--home DIR] [--tmp DIR] [--gpu] [--max-gb N]
                  [--max-file-gb N] [--max-files N] [--min-free-gb N] [--min-free-inodes N] [--] command [args...]"""
HELP = """options (before the command, which may follow --):
  --ro PATH             a path the command may read; repeatable
  --rw PATH             a path the command may read and write; repeatable
  --home DIR            HOME of the command (default: its temporary directory)
  --tmp DIR             TMPDIR of the command (default: a new private directory in the caller's TMPDIR)
  --gpu                 the GPU's device files, and write access to /proc, where CUDA names its threads
  --max-gb N            what the writable paths may hold, in GB (default 64)
  --max-file-gb N       the largest file, in GB (default 16)
  --max-files N         the most files, folders and links in the writable paths (default 1000000)
  --min-free-gb N       free GB that every disk of the writable paths keeps (default 20 with NEAT_SANDBOX=required,
                        else 2)
  --min-free-inodes N   free inodes that every such disk keeps (default 1000000 with NEAT_SANDBOX=required, else
                        100000)
  -h, --help            show this help and exit"""

# seccomp: a classic BPF program over struct seccomp_data (nr at offset 0, arch at 4, argument i from 16 + 8 i)
PR_SET_SECCOMP, SECCOMP_MODE_FILTER = 22, 2
AUDIT_ARCH_X86_64, X32_SYSCALL_BIT = 0xC000003E, 0x40000000
NR_IOCTL, NR_SOCKET, NR_SETPRIORITY, NR_IOPRIO_SET, NR_IO_URING_SETUP = 16, 41, 141, 251, 425
NO_EFFECT = (90, 91, 92, 93, 94, 132, 188, 189, 190, 197, 198, 199, 235, 260, 261, 268, 280, 452, 463, 466, 469)
# chmod fchmod chown fchown lchown utime setxattr lsetxattr fsetxattr removexattr lremovexattr fremovexattr utimes
# fchownat futimesat fchmodat utimensat fchmodat2 setxattrat removexattrat file_setattr
KEYRINGS = (248, 249, 250)                                   # add_key request_key keyctl
OWN_PROCESS = (142, 144, 203, 302, 314)   # sched_setparam sched_setscheduler sched_setaffinity prlimit64 sched_setattr
AF_UNIX, AF_NETLINK, SOCK_TYPE_MASK, SOCK_SEQPACKET = 1, 16, 0xF, 5
TIOCSTI, TIOCLINUX = 0x5412, 0x541C
PRIO_PROCESS, IOPRIO_WHO_PROCESS = 0, 1
EPERM, EACCES, ENOSYS = 1, 13, 38
RET_ALLOW, RET_ERRNO = 0x7FFF0000, 0x00050000
LD, AND, JEQ, JGE, RET = 0x20, 0x54, 0x15, 0x35, 0x06   # BPF_LD|W|ABS, ALU|AND|K, JMP|JEQ|K, JMP|JGE|K, RET|K
RETURNS = {"allow": RET_ALLOW, "no effect": RET_ERRNO | 0, "eperm": RET_ERRNO | EPERM,
           "eacces": RET_ERRNO | EACCES, "enosys": RET_ERRNO | ENOSYS}


def seccomp_program():
    """The filter as (code, jump if true, jump if false, k); jumps name a label, 0 is the next instruction."""
    code, labels = [], {}

    def op(c, k=0, jt=0, jf=0):
        code.append((c, jt, jf, k))

    def label(name):
        labels[name] = len(code)

    op(LD, 4)                                         # the architecture: x86_64 only
    op(JEQ, AUDIT_ARCH_X86_64, 0, "enosys")
    op(LD, 0)                                         # the system call number
    op(JGE, X32_SYSCALL_BIT, "enosys")                # the x32 ABI
    op(JEQ, NR_IO_URING_SETUP, "enosys")
    for nr in NO_EFFECT:
        op(JEQ, nr, "no effect")
    for nr in KEYRINGS:
        op(JEQ, nr, "eperm")
    for nr in OWN_PROCESS:
        op(JEQ, nr, "pid 0")
    op(JEQ, NR_SETPRIORITY, "priority")
    op(JEQ, NR_IOPRIO_SET, "io priority")
    op(JEQ, NR_SOCKET, "socket")
    op(JEQ, NR_IOCTL, "ioctl", "allow")
    label("pid 0")                                    # the first argument, a pid, must be 0 (the caller)
    op(LD, 16)
    op(JEQ, 0, "allow", "eperm")
    label("priority")                                 # setpriority(PRIO_PROCESS, 0, ...)
    op(LD, 16)
    op(JEQ, PRIO_PROCESS, 0, "eperm")
    op(LD, 24)
    op(JEQ, 0, "allow", "eperm")
    label("io priority")                              # ioprio_set(IOPRIO_WHO_PROCESS, 0, ...)
    op(LD, 16)
    op(JEQ, IOPRIO_WHO_PROCESS, 0, "eperm")
    op(LD, 24)
    op(JEQ, 0, "allow", "eperm")
    label("socket")                                   # netlink, or unix with sequenced packets
    op(LD, 16)
    op(JEQ, AF_NETLINK, "allow")
    op(JEQ, AF_UNIX, 0, "eacces")
    op(LD, 24)
    op(AND, SOCK_TYPE_MASK)
    op(JEQ, SOCK_SEQPACKET, "allow", "eacces")
    label("ioctl")                                    # no typing into a terminal
    op(LD, 24)
    op(JEQ, TIOCSTI, "eperm")
    op(JEQ, TIOCLINUX, "eperm", "allow")
    for name, value in RETURNS.items():
        label(name)
        op(RET, value)
    resolved = []
    for i, (c, jt, jf, k) in enumerate(code):
        jumps = [labels[j] - i - 1 if isinstance(j, str) else j for j in (jt, jf)]
        assert all(0 <= j < 256 for j in jumps)
        resolved.append(struct.pack("=HBBI", c, jumps[0], jumps[1], k))
    return b"".join(resolved), len(resolved)


class SockFprog(ctypes.Structure):
    _fields_ = [("len", ctypes.c_ushort), ("filter", ctypes.c_void_p)]


libc = ctypes.CDLL(None, use_errno=True)
libc.syscall.restype = ctypes.c_long


def call(ret, what):
    if ret < 0:
        raise OSError(ctypes.get_errno(), f"landlock {what}: {os.strerror(ctypes.get_errno())}")
    return ret


def restrict(read_only, read_write, proc_write):
    """Restrict this process and its future children to the given paths, then install the seccomp filter."""
    abi = call(libc.syscall(SYS_CREATE_RULESET, None, ctypes.c_size_t(0), 1), "ABI query")
    fs = FS_ABI1 | (REFER if abi >= 2 else 0) | (TRUNCATE if abi >= 3 else 0) | (IOCTL_DEV if abi >= 5 else 0)
    net = 0b11 if abi >= 4 else 0        # TCP bind and connect: handled, and no rule allows them
    scoped = 0b11 if abi >= 6 else 0     # abstract unix sockets and signals
    size = 24 if abi >= 6 else 16
    attr = ctypes.create_string_buffer(struct.pack("QQQ", fs, net, scoped)[:size], size)
    ruleset = call(libc.syscall(SYS_CREATE_RULESET, attr, ctypes.c_size_t(size), 0), "create_ruleset")
    for paths, rights in ((read_only, READ_ONLY), (read_write, fs), (proc_write, READ_ONLY | PROC_WRITE)):
        for path in paths:
            if not os.path.exists(path):
                continue
            fd = os.open(path, os.O_PATH | os.O_CLOEXEC)
            allowed = (rights if os.path.isdir(path) else rights & FILE_RIGHTS) & fs
            rule = ctypes.create_string_buffer(struct.pack("=Qi", allowed, fd), 12)
            call(libc.syscall(SYS_ADD_RULE, ruleset, RULE_PATH_BENEATH, rule, 0), f"add_rule {path}")
            os.close(fd)
    call(libc.prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0), "no_new_privs")
    call(libc.syscall(SYS_RESTRICT_SELF, ruleset, 0), "restrict_self")
    os.close(ruleset)
    program, length = seccomp_program()
    buffer = ctypes.create_string_buffer(program)
    fprog = SockFprog(length, ctypes.cast(buffer, ctypes.c_void_p))
    call(libc.prctl(PR_SET_SECCOMP, SECCOMP_MODE_FILTER, ctypes.byref(fprog), 0, 0), "seccomp filter")


def processes_below(root):
    """The live processes below root, from the parent links of /proc."""
    children = {}
    for name in os.listdir("/proc"):
        if not name.isdigit():
            continue
        try:
            with open(f"/proc/{name}/stat", "rb") as f:
                fields = f.read().rsplit(b")", 1)[1].split()
        except (OSError, IndexError):
            continue
        children.setdefault(int(fields[1]), []).append((int(name), fields[0]))
    found, todo = [], [root]
    while todo:
        for pid, state in children.get(todo.pop(), []):
            todo.append(pid)
            if state != b"Z":
                found.append(pid)
    return found


def reap():
    while True:
        try:
            if os.waitpid(-1, os.WNOHANG)[0] == 0:
                return
        except ChildProcessError:
            return


def kill_below():
    """SIGKILL to every process below sandbox.py, the command and all it started, detached ones included; returns how
    many there were."""
    pids = processes_below(os.getpid())
    for pid in pids:
        try:
            os.kill(pid, signal.SIGKILL)
        except OSError:
            pass
    return len(pids)


def kill_left_behind():
    """Kill every process the command left behind: as the subreaper, sandbox.py has adopted the orphans."""
    deadline = time.monotonic() + 60
    while time.monotonic() < deadline:
        reap()
        if not kill_below():
            return
        time.sleep(0.1)
    print("sandbox.py: WARNING, processes of the command survived SIGKILL for a minute", file=sys.stderr)


def disk_usage(paths, max_entries):
    """(bytes on disk, entries) below the given paths, each file counted once; the walk stops once it has counted more
    than max_entries entries (files, folders and links), so that its cost stays bounded."""
    seen, total = set(), 0
    for top in paths:
        for root, dirs, files in os.walk(top):
            for name in [""] + dirs + files:
                try:
                    st = os.lstat(os.path.join(root, name))
                except OSError:
                    continue
                if (st.st_dev, st.st_ino) not in seen:
                    seen.add((st.st_dev, st.st_ino))
                    total += st.st_blocks * 512
                    if len(seen) > max_entries:
                        return total, len(seen)
    return total, len(seen)


def mount_point(path):
    """The mount point of the file system that holds path."""
    path = os.path.realpath(path)
    while not os.path.ismount(path):
        path = os.path.dirname(path)
    return path


def short_of_space(paths, min_free_gb, min_free_inodes, temporary):
    """Why a file system of the writable paths is past a floor, or None: less than min_free_gb GB or fewer than
    min_free_inodes inodes free (a file system that counts no inodes reports none). The reason names the disk, and
    for the private temporary directory (temporary, or None) that TMPDIR moves it."""
    for path in paths:
        try:
            fs = os.statvfs(path)
        except OSError:
            continue
        free = fs.f_bavail * fs.f_frsize
        if free < min_free_gb * 1e9:
            short = f"{free / 1e9:.3g} GB free, less than the floor of {min_free_gb:g} GB"
        elif fs.f_files and fs.f_favail < min_free_inodes:
            short = f"{fs.f_favail} free inodes, fewer than the floor of {min_free_inodes}"
        else:
            continue
        what = (f"the sandbox's temporary directory {path} (TMPDIR moves it to another disk)" if path == temporary
                else path)
        return f"the disk of {what}, mounted at {mount_point(path)}, has {short}"
    return None


def over_size(paths, max_gb, max_files):
    """Why the writable paths hold too much, or None: more than max_gb GB, or more than max_files entries."""
    used, entries = disk_usage(paths, max_files)
    if entries > max_files:
        return f"the writable paths hold more than {max_files} files, folders and links"
    if used > max_gb * 1e9:
        return f"the writable paths hold {used / 1e9:.3g} GB, more than the limit of {max_gb:g} GB"
    return None


def ended_within(pid, pidfd, seconds):
    """Whether the child pid ends within the given seconds; it stays unreaped. Without a pidfd (Linux before 5.3) the
    child is polled every second."""
    if pidfd is not None:
        return bool(select.select([pidfd], [], [], seconds)[0])
    deadline = time.monotonic() + seconds
    while os.waitid(os.P_PID, pid, os.WEXITED | os.WNOHANG | os.WNOWAIT) is None:
        if time.monotonic() >= deadline:
            return False
        time.sleep(1)
    return True


def child(args, env, read_only, read_write, proc_write, mode, file_size):
    """In the forked child: limits, sandbox, then the command."""
    try:
        if mode != "off":
            resource.setrlimit(resource.RLIMIT_FSIZE, (file_size, file_size))
            try:
                restrict(read_only, read_write, proc_write)
            except OSError as error:
                if mode == "required":
                    print(f"sandbox.py: no Landlock sandbox ({error}); the organisers' runs require it",
                          file=sys.stderr)
                    os._exit(126)
                print(f"sandbox.py: WARNING, running without a sandbox ({error})", file=sys.stderr)
        os.dup2(os.open(os.devnull, os.O_RDONLY), 0)          # no input from the caller's terminal or socket
        os.closerange(3, os.sysconf("SC_OPEN_MAX"))           # nothing inherited beyond stdin, stdout and stderr
        os.execvpe(args[0], args, env)
    except BaseException as error:                            # noqa: BLE001 - the child must never return
        print(f"sandbox.py: cannot run {args[0]}: {error}", file=sys.stderr)
    os._exit(127)


def main():
    args, read_only, read_write, home, tmp = sys.argv[1:], [], [], None, None
    max_gb, max_file_gb, max_files, gpu = MAX_GB, MAX_FILE_GB, MAX_FILES, False
    mode = os.environ.get("NEAT_SANDBOX", "auto")
    min_free_gb, min_free_inodes = MIN_FREE["required" if mode == "required" else "home"]
    while args[:1] == ["--gpu"] or (args[:1] and args[0] in OPTIONS and len(args) > 1):
        if args[0] == "--gpu":
            gpu, args = True, args[1:]
            continue
        option, value, args = args[0], args[1], args[2:]
        if option == "--max-gb":
            max_gb = float(value)
        elif option == "--max-file-gb":
            max_file_gb = float(value)
        elif option == "--max-files":
            max_files = int(value)
        elif option == "--min-free-gb":
            min_free_gb = float(value)
        elif option == "--min-free-inodes":
            min_free_inodes = int(value)
        elif option in ("--home", "--tmp"):
            os.makedirs(value, exist_ok=True)
            home, tmp = (os.path.realpath(value), tmp) if option == "--home" else (home, os.path.realpath(value))
        else:
            (read_only if option == "--ro" else read_write).append(os.path.realpath(value))
    if args[:1] in (["-h"], ["--help"]):
        print(USAGE + "\n\n" + __doc__.split("\n\n")[0] + "\n\n" + HELP)
        return
    if args[:1] == ["--"]:
        args = args[1:]
    if not args:
        print(USAGE + "\nsandbox.py --help explains the options", file=sys.stderr)
        sys.exit(2)
    if mode == "off":
        os.execvp(args[0], args)
    private_tmp = tmp is None
    if private_tmp:
        tmp = tempfile.mkdtemp(prefix="neat-sandbox-")
    home = home or tmp
    env = {k: v for k, v in os.environ.items() if k in ENVIRONMENT or k.startswith("LC_")}
    env.update(HOME=home, TMPDIR=tmp)
    writable = read_write + [tmp] + ([home] if home != tmp else [])
    devices = list(DEVICES) + (sorted(glob.glob(GPU_DEVICES)) if gpu else [])
    read_only = list(SYSTEM_READ_ONLY) + read_only
    libc.prctl(PR_SET_CHILD_SUBREAPER, 1, 0, 0, 0)
    pid = os.fork()
    if pid == 0:
        child(args, env, read_only, writable + devices, ["/proc"] if gpu else [], mode, int(max_file_gb * 1e9))

    def forward(number, frame):                               # a signal to sandbox.py goes to the command
        try:
            os.kill(pid, number)
        except OSError:
            pass
    for sig in (signal.SIGINT, signal.SIGTERM, signal.SIGHUP):
        signal.signal(sig, forward)
    try:
        pidfd = os.pidfd_open(pid)
    except (AttributeError, OSError):
        pidfd = None
    started = walked = time.monotonic()
    reason = None
    while not ended_within(pid, pidfd, FREE_CHECK_S):         # every 5 s the floors, every minute the walk
        reason = short_of_space(writable, min_free_gb, min_free_inodes, tmp if private_tmp else None)
        if not reason and time.monotonic() - walked >= WALK_S:
            reason, walked = over_size(writable, max_gb, max_files), time.monotonic()
        if reason:
            ran = time.monotonic() - started
            after = f"{ran:.0f} s" if ran < 120 else f"{ran / 60:.0f} min"
            print(f"sandbox.py: the command is stopped after {after}: {reason}", file=sys.stderr)
            kill_below()
            break
    status = os.waitpid(pid, 0)[1]
    if pidfd is not None:
        os.close(pidfd)
    kill_left_behind()
    code = os.waitstatus_to_exitcode(status)
    code = 128 - code if code < 0 else code                   # killed by a signal: 128 + its number, as in a shell
    left = over_size(writable, max_gb, max_files) if not reason else None
    if private_tmp:
        shutil.rmtree(tmp, ignore_errors=True)
    if left:
        print(f"sandbox.py: after the command, {left}", file=sys.stderr)
        code = code or 1
    sys.exit(code)


if __name__ == "__main__":
    main()
