# Test run 2026-12-04T08:23:51

- Driver: `driver/` at ``, `vulkan.radeon.so` SHA-256 `7d9537e8f875cbd1`
- Phone: SM-S721B `S721BXXSFEZJ1`, Android 17, GPU 42.0 °C at the start

| Test | stock | radv |
|---|---|---|
| info | pass (instance 155.3 ms) | pass (instance 3.2 ms) |
| device | pass (device 1.0 ms) | pass (device 1.9 ms) |
| submit | pass (empty_cmdbuf 0.5 ms) | pass (empty_cmdbuf 0.5 ms) |
| compute | pass (gpu 0.7 ms) | pass (gpu 0.7 ms) |
| render | pass (gpu 0.8 ms) | pass (gpu 0.5 ms) |
| tess | pass (gpu 1.2 ms) | pass (gpu 1.1 ms) |
| scratch | pass (gpu 1.3 ms) | pass (gpu 3.2 ms) |
| scratchcs | pass (gpu 4.8 ms) | pass (gpu 4.4 ms) |
| queries | pass (gpu 0.7 ms) | pass (gpu 1.0 ms) |
| xfb | pass (gpu 0.9 ms) | pass (gpu 0.9 ms) |
| xfbmany | pass (gpu 2.3 ms) | pass (gpu 1.3 ms) |
| xfbmanygs | pass (gpu 1.4 ms) | pass (gpu 1.4 ms) |
| textures | pass (device 1.3 ms) | pass (device 1.7 ms) |
| mips | pass (device 1.6 ms) | pass (device 1.6 ms) |
| mrt | pass (gpu 1.0 ms) | pass (gpu 1.1 ms) |
| vertex | pass (gpu 0.8 ms) | pass (gpu 0.8 ms) |
| depth | pass (device 1.0 ms) | pass (device 1.0 ms) |
| storage | pass (device 1.5 ms) | pass (device 1.7 ms) |
| bcn | pass (device 1.5 ms) | pass (device 1.5 ms) |
| descriptors | pass (device 1.7 ms) | pass (device 1.7 ms) |
| placed | skip (instance 29.5 ms) | pass (device 3.4 ms) |
| culling | pass (device 2.0 ms) | pass (device 4.2 ms) |
| subgroup | pass (device 1.6 ms) | pass (device 1.8 ms) |
| memreq | pass (device 1.6 ms) | pass (device 1.4 ms) |

## What each driver exposes

| | stock | radv |
|---|---|---|
| GPU | Samsung Xclipse 940 | AMD Radeon Graphics (RADV TITAN) |
| Vulkan | 1.3.304 | 1.4.358 |
| Driver | Samsung Proprietary driver | radv |
| Driver info | SPAL Driver version: 25.3.3, git hash: 9d9e5e5dc2  | Mesa 26.3.0-devel |
| Vendor ID | 0x144d | 0x144d |
| Subgroup size | 64 | 64 |
| Device extensions | 165 | 224 |
| textureCompressionBC | no | yes |
| shaderFloat64 | no | yes |
| samplerFilterMinmax | no | yes |
| geometryShader | yes | yes |
| tessellationShader | yes | yes |
| depthBounds | yes | yes |
| dualSrcBlend | yes | yes |
| logicOp | yes | yes |
| multiViewport | yes | yes |
| pipelineStatisticsQuery | yes | yes |
| shaderCullDistance | yes | yes |
| fillModeNonSolid | yes | yes |
| sample BC1_RGBA_UNORM | yes | yes |
| sample BC3_UNORM | yes | yes |
| sample BC5_UNORM | no | yes |
| sample BC7_UNORM | no | yes |
| VK_KHR_maintenance5 | no | yes |
| VK_KHR_maintenance6 | no | yes |
| VK_EXT_mutable_descriptor_type | no | yes |
| VK_EXT_transform_feedback | yes | yes |
| VK_EXT_graphics_pipeline_library | yes | yes |
| VK_EXT_robustness2 | yes | yes |
| VK_KHR_robustness2 | no | yes |
| VK_EXT_custom_border_color | yes | yes |
| VK_EXT_extended_dynamic_state3 | yes | yes |
| VK_EXT_descriptor_buffer | yes | yes |
| VK_EXT_shader_module_identifier | yes | yes |
| VK_EXT_depth_clip_enable | yes | yes |
| VK_EXT_line_rasterization | yes | yes |
| VK_EXT_vertex_attribute_divisor | yes | yes |
| VK_KHR_vertex_attribute_divisor | no | yes |
| VK_EXT_attachment_feedback_loop_layout | yes | yes |
| VK_EXT_non_seamless_cube_map | yes | yes |
| VK_EXT_memory_priority | no | yes |
| VK_EXT_memory_budget | yes | yes |
| VK_EXT_conservative_rasterization | yes | yes |
| VK_EXT_fragment_shader_interlock | no | yes |
| VK_EXT_shader_stencil_export | yes | yes |
| VK_EXT_image_view_min_lod | yes | yes |
| VK_EXT_depth_bias_control | no | yes |
| VK_KHR_fragment_shading_rate | yes | yes |
| VK_EXT_mesh_shader | no | yes |
| VK_KHR_ray_tracing_pipeline | yes | yes |
| VK_KHR_ray_query | yes | yes |
