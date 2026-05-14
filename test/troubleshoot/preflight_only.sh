#!/bin/bash
set -e

source dev-container-features-test-lib

check "kubectl-preflight is executable" bash -c "kubectl-preflight version"
check "preflight symlink works" bash -c "preflight version"
check "support-bundle is not installed" bash -c "! command -v support-bundle"

reportResults
