kind: cmake

(@):
- elements/include/vulkan-stack.yml
- include/_private/cmake-recc.yml

depends:
- public-stacks/runtime-minimal.bst

variables:
  license-files-extra: spirv-headers/LICENSE
  command-subdir: spirv-headers
