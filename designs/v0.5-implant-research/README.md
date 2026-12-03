# v0.5 implant research design

Planning-only implant research model. It records the gates that must exist before any human data,
implant firmware, or clinical work. It does not approve human use.

## Implemented gates

- thermal planning estimate with explicit “not a safety determination” status;
- human-data gate: DPIA, ethics, consent/lawful basis, de-identification, local-only processing;
- egress is denied by default; human-data egress needs provider, DPIA, lawful basis, and processor agreement;
- implant evidence list: hermeticity, biocompatibility, sterilisation, EMC, MRI safety, secure update,
  safety case, clinical evidence;
- `human_use_approved` is hard-coded false in this stage.

## Test

```bash
python3 -m unittest discover -s designs/v0.5-implant-research/tests -p 'test_*.py' -v
```

## A1 evidence boundary

This branch does not contain human data, implant firmware, clinical evidence, or a thermal-safety
determination. Human use requires qualified medical, safety, and regulatory review outside this
repository.
