kind: autotools

(@):
- elements/cross-compilers/aarch64-vars.yml
- elements/bootstrap/include/binutils-source.yml
- elements/cross-compilers/binutils-common.yml
- include/_private/autotools-recc.yml

build-depends:
  (>):
  - components/bison.bst
  - components/flex.bst
  - components/texinfo.bst

depends:
- components/zstd.bst
