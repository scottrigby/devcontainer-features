#!/bin/bash
set -e

source dev-container-features-test-lib

check "kubectl-kots is executable" bash -c "kubectl-kots --help"
check "kots symlink works" bash -c "kots --help"
check "replicated is executable" bash -c "replicated version"
check "kubectl-preflight is executable" bash -c "kubectl-preflight version"
check "preflight symlink works" bash -c "preflight version"
check "kubectl-support_bundle is executable" bash -c "kubectl-support_bundle version"
check "support-bundle symlink works" bash -c "support-bundle version"

reportResults
