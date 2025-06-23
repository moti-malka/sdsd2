kind: cmake

(@):
- include/_private/cmake-recc.yml

depends:
- public-stacks/runtime-minimal.bst
- components/cairo.bst

variables:
  cmake-local: >-
    -DCMAKE_POLICY_VERSION_MINIMUM=3.5

sources:
- kind: git_repo
  url: github:dyne/frei0r.git
  track: v*
  ref: v2.5.0-0-g0dbbac5258c518e596a64fedcbb1198403dcc981
