kind: autotools

(@):
- elements/include/ostree-source.yml
- include/_private/autotools-recc.yml

build-depends:
  (>):
  - components/bison.bst
  - components/git-minimal.bst
  - components/gobject-introspection.bst

depends:
- components/curl.bst
- components/glib.bst
- components/gpgme.bst
- components/e2fsprogs.bst
- components/fuse3.bst
- components/libarchive.bst
- components/gnupg.bst

variables:
  conf-local: >-
    --with-dracut
    --with-libarchive
    --with-curl
    --without-soup

public:
  bst:
    split-rules:
      devel:
        (>):
        - "%{libdir}/libostree.so"
