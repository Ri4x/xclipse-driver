# BENCHMARKS

Resultados medidos y conservados en `results/`. No se mezclan resultados con
renderizado incorrecto, fallos del proceso, GPU faults ni clocks incompatibles.
Las cifras históricas proceden de `docs/PROGRESS.md`; la auditoría del 2026-12-04
confirmó el dispositivo objetivo por modelo mediante ADB y conserva los
resultados físicos en `results/`.

El build reproducido en esta auditoría es:

- ZIP: `driver/dist/radv-xclipse-26.3.0-devel.zip`
- SHA-256: `1E653D07B117374AA813077B8751A47D39963655F02378D98815DE99EC45194A`
- ELF: `driver/build-android/vulkan.radeon.so`
- SHA-256: `7D9537E8F875CBD1AA82D701A4CC1CFD4A0BC0E2FA0987AD73C4933DBA45EE76`

## Smoke test funcional actual

`results/2026-12-04_082351/` contiene 25 pruebas A/B en el SM-S721B con
Android 17, build `S721BXXSFEZJ1`:

| Driver | Resultado |
|---|---|
| RADV | 25/25 PASS |
| Samsung | 24 PASS, `placed` SKIP por extensión no expuesta |

No hubo page faults, resets, timeouts ni cuelgues. Esta prueba valida la base
funcional del build; no mide rendimiento de juegos.

## Rendimiento nativo actual

`results/2026-12-04_083018/` ejecutó siete muestras por métrica después de
calentamiento, con orden alternado:

| Métrica | Samsung | RADV | Comparación |
|---|---:|---:|---|
| FP32 | 2,420 GFLOPS | 2,420 GFLOPS | igual |
| Shader copy | 34.6 GB/s | 34.6 GB/s | igual |
| `vkCmdCopyBuffer` | 36.0 GB/s | 34.6 GB/s | RADV -4% |
| Fill opaco | 25.5 Gpixel/s | 25.3 Gpixel/s | igual |
| CPU por draw | 0.199 µs | 0.209 µs | RADV +5% coste |
| GPU por draw | 0.144 µs | 0.191 µs | RADV +33% coste |
| Compile mediana | 12.5 ms | 4.31 ms | RADV 2.90x mejor |
| Primera compilación | 17.1 ms | 5.18 ms | RADV 3.31x mejor |

La ejecución pasó todas las pruebas. Los resultados no habilitan una
optimización por sí solos; sirven como línea base para el siguiente cambio.

## Comparación de bajo nivel

| Métrica | Samsung | RADV Xclipse | Lectura |
|---|---:|---:|---|
| FP32 | 2,423 GFLOPS | 2,420 GFLOPS | equivalente |
| Copia por shader | 48.4 GB/s | 47.2 GB/s | equivalente |
| `vkCmdCopyBuffer` | 36.0 GB/s | 48.8 GB/s | RADV 1.35x |
| Fill opaco 1080p | 25.5 Gpixel/s | 25.5 Gpixel/s | equivalente |
| Compilación de pipeline, mediana | 13.1 ms | 5.0 ms | RADV 2.6x |
| CPU por draw pequeño | 0.152 µs | 0.253 µs | RADV peor |

Fuente: pruebas nativas con calentamiento, `results/2026-10-10_184607`.
El coste de draw y las cifras de compilación no son FPS de un juego.

## Heaven 4.0: NGG culling

Estudio de cinco pares válidos, modo de rendimiento fijo, mismo driver y
configuración, sin GPU faults y con revisión visual:

| Variante | FPS medio | 1% low |
|---|---:|---:|
| RADV con culling | 38.98 | 8.75 |
| RADV sin culling (`RADV_PERFTEST=nggc` ausente / `nonggc`) | 50.16 | 10.64 |
| Diferencia | **+28.29%** | **+21.62%** |

Fuente: `results/2026-10-17_163705-game-compare`. Es una optimización candidata
validada en ese punto de operación, no una afirmación universal: falta repetirla
con clocks normales estables y separar completamente la ruta de presentación.

## GTA V, escena del prólogo

Tres rondas por driver, lanzamientos fríos, 1404x648, condiciones térmicas
controladas, RADV con BCn `none` y Samsung con BCn `full`:

| Métrica | RADV | Samsung | Resultado |
|---|---:|---:|---|
| Tiempo hasta gameplay | 133 s | 200 s | RADV 34% menor |
| FPS medio | 31.1 | 30.7 | equivalente |
| 1% low | 15.0 | 8.9 | RADV +69% |
| Stutters/min | 17.7 | 21.0 | RADV menor |
| GPU busy | 55% / 371 MHz | 76% / 404 MHz | menos trabajo RADV |
| Memoria GPU máxima | 800 MB | 894 MB | RADV -11% |
| Temperatura de piel máxima | 40.4 °C | 42.7 °C | RADV -2.3 °C |

Fuente: `results/20261029-113104-play`. El teléfono estaba conectado por USB:
no se calculó energía por frame. La diferencia de textura de Samsung se observó
visualmente, pero su causa exacta (probable decodificación BCn del wrapper) sigue
sin demostrarse.

## Life is Strange: límites de memoria

El juego alcanza aproximadamente 2.2 GB de memoria GPU en la escena medida y puede
ser terminado por `lmkd` durante cargas en Android 17. Las pruebas históricas
atribuyeron la mayor parte a los chunks subasignados por DXVK, no a estructuras
internas del driver. `gpuswap` no es una optimización disponible para aplicaciones
normales: SELinux rechaza la escritura al nodo de swap de `sgpu`.

Estas cifras son diagnóstico de presión de memoria, no una comparación de FPS:
la supervivencia varía con el estado del teléfono y las aplicaciones en segundo
plano.

## Reglas de medición

- Ejecutar primero `pipeline/run.py` en ambos drivers.
- Repetir juegos en orden alternado, con cooldown y límite térmico.
- Registrar FPS medio, 1% low, p95/p99, stutters/min, clocks, temperatura,
  memoria disponible, RSS/swap, GPU memory y page faults.
- Revisar capturas; una ejecución con defectos o una ventana perdida se excluye.
- No llamar energía a lecturas de voltaje/corriente USB: para energía real hace
  falta instrumentación adecuada.

Comandos Windows, después de instalar la toolchain:

```powershell
.\tools\python\python.exe pipeline\run.py --drivers stock,radv
.\tools\python\python.exe pipeline\game.py --runs 3
```
