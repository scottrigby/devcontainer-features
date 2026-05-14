#!/bin/bash
set -e

source dev-container-features-test-lib

check "replicated is executable" bash -c "replicated version"

reportResults
