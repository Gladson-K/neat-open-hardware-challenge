# v1.0 regulated-product design

Planning gate for a future regulated product programme. This branch does not approve a product and
contains no clinical evidence. It makes the release contract executable so missing evidence blocks
release by construction.

## Required evidence

- intended use and claims register;
- target market and regulatory route;
- quality management system;
- risk management file;
- clinical evaluation;
- cybersecurity and secure update;
- data protection and DPIA;
- post-market surveillance;
- named human sign-off;
- external regulatory review.

## Claims scanner

`product/gates.py` rejects prohibited phrases such as “FDA approved”, “CE approved”, “clinically
validated”, “implant-ready”, “cured”, and “zero risk”. The scanner is a guardrail, not legal review.

## Test

```bash
python3 -m unittest discover -s designs/v1.0-regulated-product/tests -p 'test_*.py' -v
```

## Release boundary

All gates complete means “ready for human authorization”, not “released”. Actual release requires the
real evidence, a QMS, and qualified external review outside this repository.
