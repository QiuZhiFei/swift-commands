#!/bin/bash

set -euxo pipefail

# test
## 1. Build and run tests, Run `swift test -v`
## 2. Validates a Pod, Run `pod lib lint --verbose`
swift test -v
pod lib lint --verbose

# deploy
## Release metadata is maintained in the repository.
## 3. Publish a cocoapods podspec, Run `pod trunk push Commands.podspec --allow-warnings --verbose`.
