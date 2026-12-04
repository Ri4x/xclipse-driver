# ROADMAP

Prioridad basada en impacto esperado, dificultad y riesgo. No se habilita una
optimización por plausibilidad: cada paso necesita una medición A/B y una prueba
de corrección.

| Prioridad | Trabajo | Impacto | Dificultad | Riesgo | Criterio de salida |
|---|---|---:|---:|---:|---|
| P0 | Restaurar control de versiones local y rama `stock-reference` | crítico | baja | bajo | `git status`, hash de referencia y commit reproducible |
| P0 | Reproducir build Android y empaquetado | crítico | media | bajo | ZIP, hash del ELF y `git diff --check` documentados |
| P0 | Ejecutar el conjunto completo `xdtest` en ambos drivers | crítico | media | medio | todas las pruebas esperadas pasan sin eventos GPU |
| P1 | Aislar el page fault del command-buffer upload en GTA/DXVK | alto | alta | alto | reproducción mínima o causa descartada, sin cambiar defaults |
| P1 | Repetir RADV vs Samsung en GTA V y Heaven con clocks normales | alto | media | medio | al menos 3 pares válidos, capturas correctas y telemetría completa |
| P1 | Validar el paquete limpio en GameNative | alto | media | medio | instalación desde ZIP y configuración leída de vuelta |
| P2 | Reducir coste CPU de draws y binds | alto | alta | medio | mejora en `xdtest` y ganancia confirmada en un juego real |
| P2 | Medir/optimizar chunks de DXVK y presión de memoria | alto | alta | alto | menor pico o mayor supervivencia sin más stutter ni defectos |
| P2 | Estudiar compilación de shaders y caché persistente | medio-alto | media | bajo | menos misses/tiempo de carga en un juego con muchos pipelines |
| P3 | Mejorar estabilidad de frame-time y presentación | alto | alta | alto | p95/p99 y stutters mejoran sin cambiar la escena |
| P3 | Texturas BC4/BC5/BC6H/BC7 y filtros lineales | medio | alta | medio | exactitud dentro de tolerancia y memoria medida |
| P4 | Nintendo Switch / Eden | medio | alta | alto | título reproducible, sin hangs, con comparación contra stock |
| P4 | vkd3d-proton / D3D12 | medio | alta | alto | aplicación de prueba funcional y extensiones verificadas |
| P5 | Upstream o fork de GameNative sin wrapper para RADV | alto | alta | medio | decisión basada en benchmarks y revisión de licencia |

## Bloqueadores conocidos

- La rama y el remoto ya están restaurados; antes de cada commit se debe
  comprobar `git status` y mantener separados los cambios de sesiones paralelas.
- VOPD cuelga la Xclipse 940.
- `wave32` reduce el rendimiento ALU aproximadamente a la mitad.
- `RADV_DEBUG=nongg` cuelga la GPU; no usarlo como sustituto de culling.
- La escritura de swap GPU está bloqueada por SELinux para aplicaciones normales.
- Direct X11 llega a crear swapchain pero la presentación no está validada.

## Fuera de alcance por ahora

No se tocarán firmware, particiones, SELinux, kernel instalado ni ajustes
privilegiados. Tampoco se copiará código de proyectos sin licencia explícita.
