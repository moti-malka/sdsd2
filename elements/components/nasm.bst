kind: autotools

(@):
- include/_private/autotools-recc.yml

build-depends:
  (>):
  - components/asciidoc.bst
  - components/docbook-xml.bst
  - components/docbook-xsl.bst
  - components/groff.bst
  - components/libxslt.bst
  - components/xmlto.bst

depends:
- public-stacks/runtime-minimal.bst

variables:
  # Build script generates sources and if build-dir is used
  # it tries to generate them in directories that do not
  # exist
  build-dir: ''

config:
  build-commands:
    (>):
    - make manpages

sources:
- kind: git_repo
  url: github:netwide-assembler/nasm.git
  track: nasm-*
  exclude:
  - nasm-*rc*
  ref: nasm-3.01-0-ge9fac2faa62647bb50f1a61c26212c63c87090ae
