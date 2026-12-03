"""v0.5 implant research planning model.

This module is an engineering planning aid. It does not validate an implant, does not establish
clinical safety, and must not be used as a substitute for qualified medical, legal, or regulatory
review.
"""
from __future__ import annotations

from dataclasses import dataclass, field


@dataclass(frozen=True)
class ThermalBudget:
    power_uw: float = 10.0
    ambient_c: float = 37.0
    thermal_resistance_c_per_w: float = 500.0
    max_tissue_rise_c: float = 1.0

    def rise_c(self) -> float:
        return self.power_uw * 1e-6 * self.thermal_resistance_c_per_w

    def report(self):
        rise = self.rise_c()
        return {
            "rise_c": rise,
            "limit_c": self.max_tissue_rise_c,
            "within_planning_limit": rise <= self.max_tissue_rise_c,
            "status": "planning estimate, not a thermal-safety determination",
        }


@dataclass(frozen=True)
class DataGate:
    has_dpia: bool = False
    has_ethics_approval: bool = False
    has_consent_or_lawful_basis: bool = False
    deidentified: bool = False
    local_only: bool = False

    def missing(self):
        names = []
        for name, value in (
            ("DPIA", self.has_dpia),
            ("ethics approval", self.has_ethics_approval),
            ("consent or lawful basis", self.has_consent_or_lawful_basis),
            ("de-identification", self.deidentified),
            ("local-only processing", self.local_only),
        ):
            if not value:
                names.append(name)
        return names

    def approved_for_human_data(self) -> bool:
        return not self.missing()


@dataclass(frozen=True)
class EgressRequest:
    provider: str
    contains_human_data: bool
    approved_provider: bool = False
    dpia: bool = False
    lawful_basis: bool = False
    processor_agreement: bool = False


def allow_egress(request: EgressRequest) -> tuple[bool, str]:
    """Deny by default. Human data requires every privacy and provider gate."""
    if not request.contains_human_data:
        return (False, "denied: external egress is unnecessary for this research stage")
    missing = [
        name for name, ok in (
            ("approved provider", request.approved_provider),
            ("DPIA", request.dpia),
            ("lawful basis", request.lawful_basis),
            ("processor agreement", request.processor_agreement),
        ) if not ok
    ]
    if missing:
        return (False, "denied: " + ", ".join(missing))
    return (True, "allowed: all human-data egress gates recorded")


@dataclass(frozen=True)
class ImplantEvidence:
    hermetic_packaging: bool = False
    biocompatibility: bool = False
    sterilisation: bool = False
    emc_review: bool = False
    mri_safety_review: bool = False
    secure_update: bool = False
    safety_case: bool = False
    clinical_evidence: bool = False

    def missing(self):
        names = []
        for name, value in (
            ("hermetic packaging", self.hermetic_packaging),
            ("biocompatibility", self.biocompatibility),
            ("sterilisation", self.sterilisation),
            ("EMC review", self.emc_review),
            ("MRI safety review", self.mri_safety_review),
            ("secure update", self.secure_update),
            ("safety case", self.safety_case),
            ("clinical evidence", self.clinical_evidence),
        ):
            if not value:
                names.append(name)
        return names

    def research_ready(self) -> bool:
        return not self.missing()


@dataclass
class ImplantReadiness:
    data_gate: DataGate = field(default_factory=DataGate)
    evidence: ImplantEvidence = field(default_factory=ImplantEvidence)

    def status(self):
        return {
            "human_data_allowed": self.data_gate.approved_for_human_data(),
            "research_evidence_complete": self.evidence.research_ready(),
            "human_use_approved": False,
            "reason": "human use requires qualified medical, safety, and regulatory review",
        }
