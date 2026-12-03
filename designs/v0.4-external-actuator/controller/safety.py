"""v0.4 external actuator safety model.

This is a simulation-only bench model. The decoder produces advisory velocity commands. A separate,
independently authoritative safety monitor owns the enable/E-stop state and can always force a safe
output. The model has no path from neural data to actuator power.
"""
from __future__ import annotations

import math
from dataclasses import dataclass


@dataclass(frozen=True)
class Limits:
    max_abs_position_m: float = 0.8
    max_abs_velocity_m_s: float = 1.5
    max_abs_force_n: float = 20.0
    max_temperature_c: float = 55.0
    max_frame_age_ns: int = 12_000_000


@dataclass(frozen=True)
class DecoderFrame:
    seq: int
    vx_m_s: float
    vy_m_s: float
    t_ns: int


@dataclass(frozen=True)
class ActuatorCommand:
    force_n: float
    enabled: bool
    safe: bool
    reason: str


class SafetyMonitor:
    """Independent state machine. Decoder input cannot clear an E-stop or fault."""

    def __init__(self, limits: Limits = Limits()):
        self.limits = limits
        self.enabled = True
        self.estop_latched = False
        self.fault: str | None = None

    def trip(self, reason: str):
        self.fault = reason

    def emergency_stop(self):
        self.estop_latched = True

    def reset(self, human_authorized: bool = False):
        if not human_authorized:
            raise PermissionError("E-stop reset requires explicit human authorization")
        self.estop_latched = False
        self.fault = None
        self.enabled = True

    def safe_to_run(self) -> bool:
        return self.enabled and not self.estop_latched and self.fault is None


class ActuatorController:
    """Velocity loop with hard limits, watchdog, and a separate safety monitor."""

    def __init__(self, monitor: SafetyMonitor, kp: float = 8.0):
        self.monitor = monitor
        self.kp = kp
        self.last_good_ns: int | None = None

    def command(self, frame: DecoderFrame | None, now_ns: int, position_m: float,
                velocity_m_s: float, temperature_c: float) -> ActuatorCommand:
        limits = self.monitor.limits
        if abs(position_m) > limits.max_abs_position_m:
            self.monitor.trip("position limit")
        if abs(velocity_m_s) > limits.max_abs_velocity_m_s:
            self.monitor.trip("velocity limit")
        if temperature_c > limits.max_temperature_c:
            self.monitor.trip("temperature limit")

        if frame is None:
            self.monitor.trip("decoder link lost")
        else:
            age = now_ns - frame.t_ns
            if age < 0 or age > limits.max_frame_age_ns:
                self.monitor.trip("decoder frame stale")
            elif not math.isfinite(frame.vx_m_s) or not math.isfinite(frame.vy_m_s):
                self.monitor.trip("non-finite decoder command")
            else:
                self.last_good_ns = now_ns

        if not self.monitor.safe_to_run():
            return ActuatorCommand(0.0, False, True, self.monitor.fault or "stopped")

        desired = frame.vx_m_s
        desired = max(-limits.max_abs_velocity_m_s, min(limits.max_abs_velocity_m_s, desired))
        force = self.kp * (desired - velocity_m_s)
        force = max(-limits.max_abs_force_n, min(limits.max_abs_force_n, force))
        return ActuatorCommand(force, True, False, "run")


class ExternalPlant:
    """Simple mass/damper plant for bench simulation; not a physical actuator model."""

    def __init__(self, mass_kg: float = 1.0, damping: float = 2.0):
        self.mass_kg = mass_kg
        self.damping = damping
        self.position_m = 0.0
        self.velocity_m_s = 0.0

    def step(self, command: ActuatorCommand, dt_s: float):
        if not command.enabled or command.safe:
            force = 0.0
        else:
            force = command.force_n
        acceleration = (force - self.damping * self.velocity_m_s) / self.mass_kg
        self.velocity_m_s += acceleration * dt_s
        self.position_m += self.velocity_m_s * dt_s
        return self.position_m, self.velocity_m_s
