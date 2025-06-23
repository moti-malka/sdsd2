kind: autotools

(@):
- include/_private/autotools-recc.yml

variables:
  build-dir: ''

sources:
- kind: git_repo
  url: github:vcrhonek/hwdata.git
  track: v*
  exclude:
  - 'v*-*'
  ref: v0.400-0-gf5ce55230206fd647bbcae42012094eb04640740
