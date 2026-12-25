# Test run for --orig-lg-fallback (LANGIDENT_ORIG_LG_FALLBACK_OPTION) on BNL newspapers.
# Same options as v2-0-2, plus the fallback, but writes to the sandbox buckets under
# its own run version so that production results stay untouched.
#
# Usage:
# 1. Reuse the v2-0-2 predictions, so that only statistics and decisions are recomputed:
#   aws s3 sync \
#     s3://115-canonical-processed-final/langident/langident-lid_stage1-ensemble_multilingual_v2-0-2/BNL/ \
#     s3://130-component-sandbox/langident/langident-lid_stage1-ensemble_multilingual_v2-0-5-orig-lg-fallback-test/BNL/ \
#     --exclude "*" --include "*.jsonl.bz2"
#
# 2. Compute the decisions. Years without copied predictions are computed from scratch:
#   make collection \
#     CFG=configs/config-langidentocrqa_canonical-lid-ensemble_multilingual_v2-0-5-orig-lg-fallback-test.mk
#
# 3. Compare the test run with v2-0-2, both limited to BNL:
#   make evaluate \
#     CFG=configs/config-langidentocrqa_canonical-lid-ensemble_multilingual_v2-0-5-orig-lg-fallback-test.mk
#   make evaluate \
#     EVALUATE_RUN_PATH=s3://115-canonical-processed-final/langident/langident-lid-ensemble_multilingual_v2-0-2/BNL

NEWSPAPER_FNMATCH ?= BNL/*
# Existing newspaper lists are reused, so keep a separate one for this run
NEWSPAPERS_TO_PROCESS_FILE ?= $(BUILD_DIR)/newspapers-orig-lg-fallback-test.txt

S3_BUCKET_LANGIDENT_STAGE1 ?= 130-component-sandbox
S3_BUCKET_LANGIDENT ?= 140-processed-data-sandbox

RUN_VERSION_LANGIDENT ?= v2-0-5-orig-lg-fallback-test

LANGIDENT_ORIG_LG_FALLBACK_OPTION ?= --orig-lg-fallback

include configs/config-langidentocrqa_canonical-lid-ensemble_multilingual_v2-0-2.mk
