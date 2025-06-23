kind: cmake

build-depends:
- components/_private/cmake-stage1.bst
- components/gcc.bst
- components/gettext.bst
- components/git-minimal.bst
- components/libuuid-static.bst
- components/ninja.bst
- components/pkg-config.bst
- components/stripper.bst

depends:
- components/glog.bst
- components/grpc.bst
- components/openssl.bst
- components/protobuf.bst
- components/tomlplusplus.bst

variables:
  cmake-local: >-
    -DBUILD_TESTING=OFF
    -DOCI=OFF
    -DTOOLS=OFF
    -DRECC=ON

(@): elements/include/buildbox.yml
