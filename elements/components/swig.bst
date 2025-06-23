kind: autotools

(@):
- include/_private/autotools-recc.yml

build-depends:
  (>):
  - components/bison.bst
  - components/flex.bst

depends:
- public-stacks/runtime-minimal.bst

sources:
- kind: git_repo
  url: github:swig/swig.git
  track: v*
  exclude:
  - '*beta*'
  ref: v4.4.0-0-gbb50f6c557294da35212493bc21b1173950d2658
