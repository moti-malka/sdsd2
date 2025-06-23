kind: cmake

(@):
- include/_private/cmake-recc.yml

build-depends:
- components/_private/cmake-vendored.bst
- components/bison.bst
- components/flex.bst
- components/gettext.bst
- components/ninja.bst
- components/pkg-config.bst
- components/python3.bst
- components/recc.bst
- components/stripper.bst
- filename: components/gcc.bst
  config:
    digest-environment: RECC_REMOTE_PLATFORM_chrootRootDigest

depends:
- public-stacks/runtime-minimal.bst

public:
  cpe:
    version-match: '(\d+)_(\d+)_(\d+)'

sources:
- kind: git_repo
  url: github:doxygen/doxygen.git
  track: Release_*
  ref: Release_1_15_0-0-g7cca38ba5185457e6d9495bf963d4cdeacebc25a
