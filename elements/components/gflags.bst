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

variables:
  cmake-local: >-
    -DCMAKE_POLICY_VERSION_MINIMUM=3.5
    -DLIB_INSTALL_DIR:STRING="%{lib}"

sources:
- kind: git_repo
  url: github:gflags/gflags.git
  track: v*
  ref: v2.2.2-0-ge171aa2d15ed9eb17054558e0b3a6a413bb01067
