kind: cmake

(@):
- include/_private/cmake-recc.yml

build-depends:
  (>):
  - components/gobject-introspection.bst
  - components/gtk-doc.bst

depends:
- components/cairo.bst
- components/fontconfig.bst
- components/freetype.bst
- components/glib.bst
- components/jpeg.bst
- components/lcms.bst
- components/nss.bst
- components/openjpeg.bst
- components/gpgmepp.bst
- components/curl.bst

variables:
  cmake-local: >-
    -DENABLE_QT5=OFF
    -DENABLE_QT6=OFF
    -DENABLE_BOOST=OFF

environment:
  RECC_LINK: ''

public:
  bst:
    split-rules:
      devel:
        (>):
        - '%{libdir}/libpoppler-cpp.so'
        - '%{libdir}/libpoppler-glib.so'
        - '%{libdir}/libpoppler.so'

sources:
- kind: git_repo
  url: freedesktop:poppler/poppler.git
  track: poppler-*
  ref: poppler-25.10.0-0-gda906ddbfa5aa992c116fee7c95959cd79915f16
