"""v1.0 regulated-product release gate model.

This is a planning gate for a future regulated product programme. It does not certify, approve, or
legalise any product. A real release needs the actual evidence, a quality-management system, and
qualified external review.
"""
from __future__ import annotations

from dataclasses import dataclass


@dataclass(frozen=True)
class ProductEvidence:
    intended_use_and_claims: bool = False
    target_market_and_regulatory_route: bool = False
    quality_management_system: bool = False
    risk_management_file: bool = False
    clinical_evaluation: bool = False
    cybersecurity_and_secure_update: bool = False
    data_protection_and_dpia: bool = False
    post_market_surveillance: bool = False
    human_signoff: bool = False
    external_regulatory_review: bool = False

    def missing(self):
        names = []
        for name, value in (
            ("intended use and claims", self.intended_use_and_claims),
            ("target market and regulatory route", self.target_market_and_regulatory_route),
            ("quality management system", self.quality_management_system),
            ("risk management file", self.risk_management_file),
            ("clinical evaluation", self.clinical_evaluation),
            ("cybersecurity and secure update", self.cybersecurity_and_secure_update),
            ("data protection and DPIA", self.data_protection_and_dpia),
            ("post-market surveillance", self.post_market_surveillance),
            ("human sign-off", self.human_signoff),
            ("external regulatory review", self.external_regulatory_review),
        ):
            if not value:
                names.append(name)
        return names

    def release_approved(self) -> bool:
        return not self.missing()


PROHIBITED_CLAIMS = (
    "fda approved",
    "ce approved",
    "clinically validated",
    "medically validated",
    "implant-ready",
    "certified safe",
    "zero risk",
    "cures",
    "treats",
    "restores movement",
)


def claims_violations(text: str):
    """Return prohibited claim phrases found in text, case-insensitively."""
    lowered = text.lower()
    return [phrase for phrase in PROHIBITED_CLAIMS if phrase in lowered]


@dataclass(frozen=True)
class ReleaseDecision:
    approved: bool
    missing: tuple[str, ...]
    reason: str


def evaluate_release(evidence: ProductEvidence) -> ReleaseDecision:
    missing = tuple(evidence.missing())
    if missing:
        return ReleaseDecision(False, missing, "blocked: evidence incomplete")
    return ReleaseDecision(True, (), "gate complete: release still requires human authorization")
