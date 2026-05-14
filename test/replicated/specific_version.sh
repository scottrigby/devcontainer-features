#!/bin/bash
set -e

source dev-container-features-test-lib

check "replicated is executable" bash -c "replicated version"
check "specific version installed" bash -c "replicated version | grep '0.90.0'"

reportResults
