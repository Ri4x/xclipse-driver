# Xclipse 2400e Optimized

## Objetivo

Construir un paquete Vulkan importable y reproducible para el Samsung Galaxy S24 FE
(Exynos 2400e, Xclipse 940) que mejore rendimiento, estabilidad, memoria y calidad
visual en juegos de Windows y emulación de Nintendo Switch, sin root ni cambios en
firmware o particiones.

Una mejora solo se considera válida cuando:

1. pasa las pruebas de corrección;
2. no introduce cuelgues, page faults ni regresiones visuales;
3. mejora una métrica definida en una comparación repetible; y
4. conserva una configuración de referencia del driver original.

## Arquitectura actual

```text
Juego Windows
  -> Wine/Proton + FEXCore/Box64
  -> DXVK o vkd3d-proton
  -> GameNative y su wrapper Vulkan
  -> vulkan.radeon.so (Mesa RADV + ACO, Android arm64)
  -> libdrm_sgpu / DRM UAPI compatible con AMDGPU
  -> kernel sgpu Samsung
  -> Xclipse 940
```

El driver editable está en `driver/`. Es un port reducido de Mesa RADV 26.3.0-devel
basado en `radv-xclipse`, con adaptaciones para el registro MGFX2/gfx1040 de la 940.
`tests/xdtest.c` y `pipeline/run.py` forman el arnés nativo A/B contra el driver
Samsung. `pipeline/game.py`, `game_compare.py` y `play_bench.py` miden cargas reales
en GameNative.

## Hardware y restricciones verificadas

- Galaxy S24 FE SM-S721B, Exynos 2400e, Xclipse 940, 8 GB nominales.
- Android 17 / SDK 37 en la última inspección documentada.
- GPU integrada con memoria compartida; no hay VRAM dedicada.
- Kernel `sgpu` derivado de AMDGPU, sin GDS disponible para el proceso.
- Bootloader bloqueado y SELinux enforcing.
- El acceso al nodo DRM desde una aplicación normal funciona; no se requiere root.
- El teléfono puede alcanzar límites térmicos que reducen la GPU a aproximadamente
  285–307 MHz durante Life is Strange. Por ello cada benchmark debe registrar clocks,
  temperatura, presión de memoria y tiempos de frame.

## Estado funcional

El driver actual:

- expone Vulkan 1.4 y más extensiones que el driver Samsung;
- pasa las pruebas nativas de corrección registradas en `docs/PROGRESS.md`;
- ejecuta Heaven y GTA V en GameNative con renderizado revisado;
- usa BCn nativo cuando el contenedor está configurado con `BCn Emulation=none`;
- mantiene NGG culling desactivado por defecto en la 940 porque la medición mostró
  una pérdida reproducible en Heaven;
- mantiene desactivados VOPD y wave32: ambas rutas resultaron incorrectas o más lentas.

Esto no significa que todas las rutas Vulkan, juegos o versiones de GameNative sean
compatibles. El resultado más sólido de aplicación real es la comparación de GTA V
del 2026-10-29; el resultado de Heaven con culling desactivado fue en modo de
rendimiento fijo y debe separarse de los resultados a clocks normales.

## Fuentes y licencias

Las referencias fijadas están en `third_party/MANIFEST.md`. Se pueden reutilizar las
implementaciones MIT/Mesa y el código GPL del kernel respetando sus avisos. ExynosTools
no declara una licencia: se usa únicamente como referencia y no se copia código.
El trabajo sigue una metodología clean-room basada en kernel GPL, fuentes MIT/Mesa,
observación del dispositivo y pruebas propias.

## Línea de referencia

La referencia funcional es el driver Samsung (`System`) con el mismo contenedor,
juego, Wine/Proton, resolución, DXVK y condiciones térmicas. La referencia de código
es el estado original importado en `driver/` antes de cada cambio experimental.
Cada experimento debe quedar identificado por commit/hash, configuración y carpeta
`results/`.
