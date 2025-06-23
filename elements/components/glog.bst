kind: cmake

build-depends:
- components/_private/cmake-stage1.bst
- components/gcc.bst
- components/gettext.bst
- components/ninja.bst
- components/pkg-config.bst
- components/stripper.bst

depends:
- public-stacks/runtime-minimal.bst

sources:
- kind: git_repo
  url: github:google/glog.git
  track: v*
  exclude:
  - '*rc*'
  ref: v0.7.1-0-g7b134a5c82c0c0b5698bb6bf7a835b230c5638e4
