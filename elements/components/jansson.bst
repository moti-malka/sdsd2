kind: autotools

(@):
- include/_private/autotools-recc.yml

depends:
- public-stacks/runtime-minimal.bst

sources:
- kind: git_repo
  url: github:akheron/jansson.git
  track: v*
  ref: v2.14.1-0-ged5cae4ed0621ef409510f94270c9f8f263736d0
