kind: meson

(@):
- elements/include/freetype.yml
- include/_private/meson-recc.yml

build-depends:
  (>):
  - components/_private/freetype-stage1.bst

depends:
- public-stacks/runtime-minimal.bst
- components/brotli.bst
- components/libpng.bst
- components/harfbuzz.bst

public:
  bst:
    split-rules:
      devel:
        (>):
        - '%{libdir}/libfreetype.so'

  cpe:
    version-match: '(\d+)-(\d+)-(\d+)-\d*-g'
    product: 'freetype2'
    vendor: 'freetype'

variables:
  meson-local: >-
    -Dbrotli=enabled
    -Dbzip2=enabled
    -Dharfbuzz=enabled
    -Dpng=enabled
    -Dzlib=enabled
