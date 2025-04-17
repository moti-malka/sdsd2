kind: pyproject

build-depends:
- components/_private/python3-build.bst
- components/_private/python3-flit-core.bst
- components/_private/python3-installer.bst
- components/python3-minimal.bst

depends:
- public-stacks/runtime-minimal.bst

variables:
  strip-binaries: ''

sources:
- kind: git_repo
  url: github:pypa/wheel.git
  track: '*.*.*'
  ref: 0.46.1-0-g7a0ea7f7c3dd73747e37368bb074cd0d9fb49259
