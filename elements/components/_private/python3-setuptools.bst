kind: pyproject

build-depends:
- components/_private/python3-build.bst
- components/_private/python3-installer.bst
- components/python3-minimal.bst

depends:
- public-stacks/runtime-minimal.bst

config:
  build-commands:
    (<):
    # For reproducible builds
    - rm setup.cfg

variables:
  strip-binaries: ''

sources:
- kind: git_repo
  url: github:pypa/setuptools.git
  track: v*
  ref: v80.9.0-0-g9c4d383631d3951fcae0afd73b5d08ff5a262976
