#!/bin/bash
set -eufo pipefail

pushd crate1
cargo build
popd

pushd workspace1
cargo build
popd
