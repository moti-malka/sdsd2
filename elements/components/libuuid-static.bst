kind: meson
description: static version of libuuid used to compile recc

build-depends:
- components/bison.bst
- components/flex.bst
- components/gcc.bst
- components/_private/meson.bst
- components/ninja.bst
- components/python3-minimal.bst
- components/sed.bst
- components/stripper.bst

variables:
  meson-local: >-
    -Dauto_features=disabled
    -Ddefault_library=static
    -Dbuild-libuuid=enabled

(@):
- elements/include/util-linux-source.yml
