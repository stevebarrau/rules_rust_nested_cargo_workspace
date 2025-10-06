# rules_rust repro

I would like to be able to build this in Bazel.

## Cargo

```console
$ ./build_with_cargo.sh
   Compiling crate1 v0.1.0 (rules_rust_nested_cargo_workspace/crate1)
    Finished `dev` profile [unoptimized + debuginfo] target(s) in 0.05s

   Compiling w2crate2 v0.1.0 (rules_rust_nested_cargo_workspace/third_party/otherproject/workspace2/w2crate2)
   Compiling crate1 v0.1.0 (rules_rust_nested_cargo_workspace/crate1)
   Compiling w1crate2 v0.1.0 (rules_rust_nested_cargo_workspace/workspace1/w1crate2)
   Compiling w2crate1 v0.1.0 (rules_rust_nested_cargo_workspace/third_party/otherproject/workspace2/w2crate1)
   Compiling w1crate1 v0.1.0 (rules_rust_nested_cargo_workspace/workspace1/w1crate1)
    Finished `dev` profile [unoptimized + debuginfo] target(s) in 0.07s
```


## Bazel

```console
$ ./build_with_bazel.sh
error: failed to load manifest for workspace member `/T/.tmpX1PEUM/w1crate1`
referenced by workspace at `/T/.tmpX1PEUM/Cargo.toml`

Caused by:
  failed to load manifest for dependency `crate1`

Caused by:
  failed to read `/T/crate1/Cargo.toml`

Caused by:
  No such file or directory (os error 2)

Error: Failed to generate lockfile

Caused by:
    Failed to fetch crates for lockfile: exit status: 101

ERROR: error evaluating module extension @@rules_rust+//crate_universe:extensions.bzl%crate
```
