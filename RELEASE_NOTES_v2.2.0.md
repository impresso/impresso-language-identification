# Release Notes — v2.2.0

## Summary

`v2.2.0` adds Stage 2 ensemble support for the 7-class `impresso-project/language-identifier` `v2.0.0` model (`de`, `fr`, `lb`, `en`, `it`, `nl`, `zxx`), introduces opt-in/default `zxx` ("no linguistic content") short-circuiting via `--zxx-threshold`, and includes the `--orig-lg-fallback` feature from PR #27.

## Changes

### Stage 2 Ensemble (`lib/impresso_ensemble_lid.py`)
- Added `--zxx-threshold` (default `0.85`): when a LID system predicts `zxx` with probability `>= 0.85`, the ensemble short-circuits to `lg = "zxx"` (`lg_decision = "zxx-threshold"`), preventing garbled OCR and pure numeric/destination tables from being misclassified as exotic languages.
- When `zxx` is below the threshold — or when `--zxx-threshold 0` is passed — `zxx` cleanly abstains from language voting so it never casts a spurious language vote or breaks unanimity among other LID systems.
- Included `--orig-lg-fallback` for short items without LID predictions when `orig_lg` support meets `--threshold_confidence_orig_lg` (PR #27).

### Make Orchestration (`cookbook/processing_langident.mk`)
- Added `LANGIDENT_ENSEMBLE_ZXX_THRESHOLD_OPTION ?= 0.85` to configure or override `--zxx-threshold` in Stage 2 ensemble runs (set to empty or `0` to disable).

## Verification
- Syntax check: `python -m py_compile lib/impresso_ensemble_lid.py` passed.
- Verified `--zxx-threshold` abstention (`None`/`0`), short-circuit (`0.85`), and high-threshold (`0.95`) behavior on unit fixtures and 25 British Library `fi`/`tl`/`sv` false-positive articles (reducing exotic-language hallucinations from 25/25 to 0/25 with `v2.0.0` + `--zxx-threshold 0.85`).
