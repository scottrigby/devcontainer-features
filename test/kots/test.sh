#!/bin/bash
set -e

source dev-container-features-test-lib

check "kubectl-kots is executable" bash -c "kubectl-kots --help"
check "kots symlink works" bash -c "kots --help"

reportResults
