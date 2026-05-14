#!/bin/bash
set -e

source dev-container-features-test-lib

check "kubectl-kots is executable" bash -c "kubectl-kots --help"
check "kots symlink works" bash -c "kots --help"
check "specific version installed" bash -c "kubectl-kots version | grep '1.115.0'"

reportResults
