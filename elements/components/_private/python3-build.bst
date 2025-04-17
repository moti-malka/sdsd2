kind: pyproject

build-depends:
- components/_private/python3-build-bootstrap.bst
- components/_private/python3-flit-core.bst
- components/_private/python3-installer.bst
- components/python3-minimal.bst

runtime-depends:
- components/_private/python3-packaging.bst
- components/_private/python3-pyproject-hooks.bst
- public-stacks/runtime-minimal.bst

variables:
  strip-binaries: ''

sources:
- kind: git_repo
  url: github:pypa/build.git
  track: '*.*.*'
  ref: 1.3.0-0-g60e8752f69178d2b2c3563e9c8fa17aa6e11b12c
