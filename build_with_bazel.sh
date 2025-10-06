#!/bin/bash
set -eufo pipefail

bazel build //...
