#!/usr/bin/env bash
set -euo pipefail
cmake --build build-ci --target parappa_timing_test -j2
ctest --test-dir build-ci -R '^parappa_timing_test$' --output-on-failure
