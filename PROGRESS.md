# PROGRESS — resumen de trabajo

Última auditoría: 2026-12-04. El dispositivo objetivo se detectó por modelo
mediante ADB (`SM-S721B`); no se guarda ningún serial en la configuración.
Los resultados medidos se conservan en `docs/PROGRESS.md`.

## Fase 1 completada con evidencia previa

- Se leyó y respetó `AGENTS.md`, `docs/HANDOFF.md`, `docs/PROGRESS.md`,
  `docs/findings.md`, `docs/research.md` y `docs/game-setup.md`.
- La arquitectura, las referencias externas y las licencias están catalogadas en
  `third_party/MANIFEST.md`.
- Existe un harness ADB automatizado (`pipeline/run.py`) con comparación stock/RADV,
  detección de page faults/hangs, telemetría térmica y de memoria.
- Existen runners de juegos (`game.py`, `game_compare.py`, `play_bench.py`) con
  cooldown, ventanas de medición, capturas y exclusión de resultados inválidos.
- Las pruebas históricas verificaron corrección nativa, rendimiento de shaders,
  memoria, BCn, transform feedback, consultas, scratch y presentación indirecta.
- GTA V ya tiene una comparación reproducible documentada en `BENCHMARKS.md`.

## Verificado

- El driver se basa en Mesa RADV/ACO y usa el backend DRM compatible con `sgpu`.
- La 940 necesita adaptaciones de registro y semántica de caché; no debe tratarse
  como una RDNA 3 de escritorio genérica.
- VOPD no es ejecutable en este núcleo y wave32 es una pérdida en ALU.
- `gpuswap` de aplicación no funciona con el SELinux del firmware actual.
- La referencia debe medir memoria, frame-time y defectos, no solo FPS.

## Verificación realizada en esta copia

- La toolchain portable se instaló con los hashes esperados: NDK r29, Python 3.13.16,
  Meson/Ninja, Mako, Packaging, PyYAML y glslang 16.6.0.
- Build Android limpio/incremental completado el 2026-12-04 con `call tools\env.cmd
  && driver\build.cmd`.
- ZIP: `driver/dist/radv-xclipse-26.3.0-devel.zip`, 4,409,651 bytes,
  SHA-256 `1E653D07B117374AA813077B8751A47D39963655F02378D98815DE99EC45194A`.
- ELF sin strip del paquete: `driver/build-android/vulkan.radeon.so`, 18,965,888 bytes,
  SHA-256 `7D9537E8F875CBD1AA82D701A4CC1CFD4A0BC0E2FA0987AD73C4933DBA45EE76`.
- Harness nativo compilado: `tests/build/xdtest`, 251,808 bytes,
  SHA-256 `8FA0EB6BDB258BE667C285204A33E16FA6886A2CBB1B026F20B2E3EBE3CC062E`.
- El paquete contiene `meta.json`, `vulkan.radeon.so` y `NOTICE.txt`; declara Vulkan 1.4.358
  y API mínima 34.
- `tools/python/python.exe -m compileall -q pipeline`: PASS.
- `python -m unittest discover -s pipeline -p 'test_*.py'`: 21 tests PASS.
- `pipeline/run.py --help` y `pipeline/game.py --help`: PASS.

## Estado de esta copia

- El repositorio Git está disponible en `xclipse940-optimized`, con `origin`
  apuntando al fork de `Ri4x`; `upstream` se conserva solo como referencia de
  procedencia.
- `adb devices -l` muestra un dispositivo listo con modelo `SM-S721B`.
  `pipeline/run.py` lo selecciona por propiedades ADB y permite
  `ANDROID_SERIAL` solo como anulación temporal en una sesión explícita.
- Los pines de `third_party/` y la evidencia histórica se conservan; no se
  alteró el código del driver en esta adaptación documental.

## Próximo paso

Restaurar/clonar el repositorio Git sin sobrescribir archivos de trabajo, ejecutar
la toolchain portable, compilar el driver sin modificaciones de optimización,
guardar el hash del ZIP/ELF y correr primero `xdtest` de corrección. Solo después
se debe iniciar un experimento A/B de una optimización concreta.

El cuaderno histórico detallado continúa en `docs/PROGRESS.md`; no se reemplaza
con este resumen.

## Validación A/B en el teléfono — 2026-12-04

El S24 FE detectado por ADB confirmó `SM-S721B`, Android 17,
build `S721BXXSFEZJ1`. Se ejecutaron las 25 pruebas de corrección disponibles
contra Samsung y RADV usando el build reproducido localmente:
`results/2026-12-04_082351/`.

- RADV: 25/25 PASS.
- Samsung: 24 PASS y `placed` SKIP porque no expone placed mapping/map_memory2.
- Sin page faults, resets, timeouts ni hangs; `gpu_info` quedó con todos los
  contadores en cero.
- RADV expuso Vulkan 1.4.358 y 224 extensiones; Samsung 1.3.304 y 165.
- La temperatura GPU fue 42 °C al inicio y 48 °C al final.

Esta es la referencia funcional actual. Todavía no es una comparación de FPS ni
justifica una optimización nueva.

## Línea base de rendimiento nativo — 2026-12-04

`results/2026-12-04_083018/` repitió las pruebas de rendimiento en ambos drivers
con siete muestras después del calentamiento. El teléfono estaba a 45 °C GPU al
inicio y varió entre 44–53 °C durante la batería de pruebas.

| Métrica | Samsung | RADV | Lectura |
|---|---:|---:|---|
| FP32 | 2,420 GFLOPS | 2,420 GFLOPS | equivalente |
| Copia por shader | 34.6 GB/s | 34.6 GB/s | equivalente |
| `vkCmdCopyBuffer` | 36.0 GB/s | 34.6 GB/s | RADV -4% |
| Fill opaco | 25.5 Gpixel/s | 25.3 Gpixel/s | equivalente |
| CPU por draw | 0.199 µs | 0.209 µs | RADV +5% de coste |
| GPU por draw | 0.144 µs | 0.191 µs | RADV +33% de coste |
| Compilación mediana | 12.5 ms | 4.31 ms | RADV 2.90x mejor |
| Primera compilación | 17.1 ms | 5.18 ms | RADV 3.31x mejor |

La referencia confirma que el cuello de draws pequeños sigue abierto, mientras
la compilación de shaders es una ventaja reproducible de RADV. No se cambió
ningún default.

## Continuación independiente

La rama activa `xclipse940-optimized` se publica en el fork de `Ri4x`,
conservando el historial técnico y los avisos de licencia. La configuración Git
queda:

```text
origin   https://github.com/Ri4x/xclipse-driver.git
upstream (referencia de solo lectura)
```

No se modifica `upstream` ni se abre Pull Request durante esta continuación sin
una solicitud explícita.

## Adaptación documental — 2026-12-04

- `AGENTS.md` quedó como guía compartida para OpenCode, Claude Code y Codex.
- Se eliminaron identidad, enlaces de soporte y reglas personales heredadas;
  se conservaron créditos, licencias, pins y resultados técnicos.
- La identidad local quedó configurada como `Ri4x` con el no-reply verificado
  por el ID de GitHub `134462868`.
- Se añadieron reglas de un escritor por checkout, worktrees para sesiones
  paralelas y actualización de `docs/PROGRESS.md` en cada hito.
