kind: pyproject

build-depends:
- components/_private/python3-build.bst
- components/_private/python3-installer.bst
- components/_private/python3-setuptools.bst
- components/_private/python3-wheel.bst
- components/python3-minimal.bst

depends:
- components/ninja.bst

variables:
  strip-binaries: ''

sources:
- kind: git_repo
  url: github:mesonbuild/meson.git
  track: '*.*.*'
  exclude:
  - '*rc*'
  ref: 1.9.1-0-g751b09390996163348612f0b106114256305ee40
- kind: patch
  path: patches/meson/recc.patch
