"""Bit-exact Python model for designs/v0.2-decoder-optimization/rtl/neat_decoder.v."""
from __future__ import annotations

K_FAST = 2
K_SLOW = 6
N_CHANNELS = 96
A_BITS = 15
SF_BITS = A_BITS + K_FAST
SS_BITS = A_BITS + K_SLOW


def s8(value: int) -> int:
    value &= 0xFF
    return value - 256 if value & 0x80 else value


def pack_config(wfx, wfy, wsx, wsy):
    return [((wfx[c] & 0xFF) | ((wfy[c] & 0xFF) << 8) |
             ((wsx[c] & 0xFF) << 16) | ((wsy[c] & 0xFF) << 24)) for c in range(N_CHANNELS)]


def unpack_config(words):
    assert len(words) == N_CHANNELS
    return ([s8(words[c]) for c in range(N_CHANNELS)],
            [s8(words[c] >> 8) for c in range(N_CHANNELS)],
            [s8(words[c] >> 16) for c in range(N_CHANNELS)],
            [s8(words[c] >> 24) for c in range(N_CHANNELS)])


def decode(spikes, words):
    """Return [(x, y), ...] for each 4 ms bin; `spikes[bin]` is a channel list."""
    wfx, wfy, wsx, wsy = unpack_config(words)
    afx = afy = asx = asy = 0
    sfx = sfy = ssx = ssy = 0
    out = []
    for channels in spikes:
        for c in channels:
            if not 0 <= c < N_CHANNELS:
                raise ValueError(f"channel out of range: {c}")
            afx += wfx[c]; afy += wfy[c]
            asx += wsx[c]; asy += wsy[c]
        sfx = sfx - (sfx >> K_FAST) + afx
        sfy = sfy - (sfy >> K_FAST) + afy
        ssx = ssx - (ssx >> K_SLOW) + asx
        ssy = ssy - (ssy >> K_SLOW) + asy
        afx = afy = asx = asy = 0
        out.append((sfx + ssx, sfy + ssy))
    return out


def stream_tokens(spikes):
    """Token stream for tb/tb_neat.v: channel byte, 0xFF tick, 0xFE end."""
    tokens = []
    for channels in spikes:
        tokens.extend(int(c) for c in channels)
        tokens.append(0xFF)
    tokens.append(0xFE)
    return tokens


def write_config_hex(path, words):
    lines = [f"@{addr:04x} {word:08x}" for addr, word in enumerate(words)]
    with open(path, "w", encoding="ascii") as handle:
        handle.write("\n".join(lines) + "\n")


def write_stream_hex(path, tokens):
    with open(path, "w", encoding="ascii") as handle:
        handle.write("\n".join(f"{token:02x}" for token in tokens) + "\n")


def read_outputs(path):
    values = []
    with open(path, encoding="ascii") as handle:
        for line in handle:
            fields = line.split()
            if fields:
                values.append((int(fields[1]), int(fields[2])))
    return values
