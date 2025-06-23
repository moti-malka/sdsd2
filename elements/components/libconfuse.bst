kind: autotools

(@):
- include/_private/autotools-recc.yml

build-depends:
  (>):
  - components/flex.bst

depends:
- public-stacks/runtime-minimal.bst

sources:
- kind: git_repo
  url: github:martinh/libconfuse.git
  track: v*.*
  ref: v3.3-0-ga42aebf13db33afd575da6e63f55163d371f776d
