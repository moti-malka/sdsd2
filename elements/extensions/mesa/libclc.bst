kind: cmake

(@):
- elements/include/llvm.yml
- elements/extensions/mesa/config.yml
- include/_private/cmake-recc.yml

depends:
- public-stacks/runtime-minimal.bst

build-depends:
  (>):
  - components/llvm.bst
  - components/python3.bst
  - components/spirv-llvm-translator.bst
  - components/spirv-tools.bst

variables:
  cmake: cmake "-B%{build-dir}" -Slibclc -G"%{generator}" %{cmake-args}
