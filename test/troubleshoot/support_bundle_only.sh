#!/bin/bash
set -e

source dev-container-features-test-lib

check "kubectl-support_bundle is executable" bash -c "kubectl-support_bundle version"
check "support-bundle symlink works" bash -c "support-bundle version"
check "preflight is not installed" bash -c "! command -v preflight"

reportResults
