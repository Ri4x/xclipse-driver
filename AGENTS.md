# Xclipse driver — shared project instructions

These instructions are the source of truth for OpenCode, Claude Code and Codex.
`CLAUDE.md` imports this file; keep both compatible by changing this file rather
than duplicating instructions. The repository is an independent continuation of
the open-source Xclipse work. Preserve technical provenance, licenses and
credits; do not imply ownership of upstream code or hardware discoveries.

## Goal and current scope

Build a reproducible, importable Vulkan performance package for the Samsung
Galaxy S24 FE (Exynos 2400e, Xclipse 940), without root, firmware changes or
privileged system modifications. A change is useful only when it preserves
correct rendering, avoids hangs/page faults, and improves a repeatable metric
such as frame time, memory pressure, efficiency or visual quality—not just
average FPS.

The editable driver is `driver/`: Mesa RADV/ACO adapted to Samsung's
amdgpu-derived `sgpu` kernel driver. `tests/xdtest.c` and `pipeline/run.py`
provide native A/B checks; `pipeline/game.py`, `game_compare.py` and
`play_bench.py` measure GameNative workloads.

## Start here

1. `docs/HANDOFF.md` — current device/app state and the next reproducible step.
2. `docs/PROGRESS.md` — detailed history, evidence and measured results.
3. `docs/findings.md` — verified hardware and kernel facts.
4. `docs/research.md` — external research, delivery and benchmark context.
5. `docs/game-setup.md` — GameNative A/B setup.

Read the newest dated progress entries before acting. Record every durable
decision, validation result and failed experiment in `docs/PROGRESS.md` so work
survives context compaction or a tool change.

## Repository and collaboration

- `origin` is the `Ri4x/xclipse-driver` continuation fork.
- `upstream` is read-only provenance for the original Xclipse repository. Never
  push to it or open a pull request there unless explicitly requested.
- Work on `xclipse940-optimized` or a named topic branch, not directly on
  `main`.
- Run `git status --short --branch` before editing, committing or switching
  tools. Preserve existing work; never reset or overwrite another session's
  changes.
- One writer per checkout. If sessions must run in parallel, use separate
  worktrees and branches, keep phone control exclusive, and recheck status and
  the diff immediately before committing.
- Keep commits focused and use the local identity configured below. Push only
  to `origin` after the change is validated and intended to be shared.
- Do not add attribution or Co-Authored-By trailers.

### Git identity

The GitHub CLI verified the active account as `Ri4x` (numeric ID
`134462868`). Its public email is hidden, so this repository uses GitHub's
privacy-preserving no-reply address:

```text
git config --local user.name "Ri4x"
git config --local user.email "134462868+Ri4x@users.noreply.github.com"
git config --local core.autocrlf false
git config --local core.longpaths true
```

Verify with `git config --local --list` before the first commit. Do not copy
identity settings from another checkout or developer.

## Layout and pinned sources

- `driver/` is the editable RADV subtree. Its upstream technical credits remain
  in `CREDITS.md` and the source notices.
- `tests/xdtest.c` is the native Vulkan correctness/performance harness.
- `pipeline/` contains build, ADB, GameNative and benchmark helpers.
- `docs/` contains operational documentation; `results/` contains measured
  reports.
- `recon/` contains read-only device surveys summarized in `docs/findings.md`.
- `third_party/` contains pinned sources. Restore exact revisions with
  `pipeline/sync_sources.py`; do not follow remote tips when reproducing an
  experiment. See `third_party/MANIFEST.md` for pins and licenses.
- `tools/` contains the portable toolchain and is intentionally kept out of
  Git. See `tools/README.md`.

Do not rewrite upstream/vendor Markdown, license files or historical result
reports merely to change wording. Adapt operational project documentation while
preserving those artifacts as evidence.

## Build and test

Windows cmd:

```bat
powershell -NoProfile -ExecutionPolicy Bypass -File tools\setup.ps1
call tools\env.cmd && driver\build.cmd
tools\python\python.exe pipeline\run.py --build-driver
tools\python\python.exe pipeline\game.py --runs 3
```

Windows PowerShell:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools\setup.ps1
cmd /d /c "call tools\env.cmd && driver\build.cmd"
.\tools\python\python.exe pipeline\run.py --build-driver
.\tools\python\python.exe pipeline\game.py --runs 3
```

Keep `env.cmd` and the driver build in the same cmd process. macOS/Linux:

```sh
sh tools/setup.sh
. tools/env.sh && driver/build.sh
tools/python/bin/python3 pipeline/run.py --build-driver
tools/python/bin/python3 pipeline/game.py --runs 3
```

The build creates `driver/dist/*.zip` containing `meta.json`,
`vulkan.radeon.so` and notices. `run.py --build-driver` can run the native
tests against both Samsung and RADV. GameNative containers must be configured
first; see `docs/HANDOFF.md` and `docs/game-setup.md`.

For documentation or agent-guidance changes, validate links/references,
configuration syntax and `git diff --check`; a phone run is unnecessary. For
Python changes, use the portable Python:

```text
tools/python/python.exe -m compileall -q pipeline
tools/python/python.exe pipeline/run.py --help
tools/python/python.exe pipeline/game.py --help
```

On macOS/Linux use `tools/python/bin/python3`.

## ADB and device safety

- Never hard-code or document a device serial. `pipeline/run.py` discovers the
  ready `SM-S721B` transport through `adb devices -l` and its model properties.
  If several matching devices exist, stop and use an explicit temporary
  `ANDROID_SERIAL`; do not bake it into the repository.
- Check manually with `adb devices -l`. The scripts find `adb` on PATH or in
  `~/platform-tools` (`%USERPROFILE%\platform-tools` on Windows).
- Wireless debugging may need `ADB_MDNS=0 adb start-server`. Reconnect the
  current transport rather than recording its address or serial in docs.
- Test binaries go under `/data/local/tmp`. Preserve the user's files,
  benchmark folders, installers and driver packages; document rather than
  delete them.
- Keep the phone awake only through the existing script safeguards while it is
  charging. Do not use key presses as a keep-alive because GameNative treats
  them as input. Scripts restore temporary settings.
- Only one process may drive the phone at a time. Do not run a benchmark while
  another script, session or person is using the device.
- Script repeated UI work using `pipeline/phone_ui.py` and
  `pipeline/gn_driver.py`. Read every saved value back, use fresh exact labels
  or coordinates, and never tap Reset container, Uninstall, Delete variable,
  Import config, Driver Manager trash icons or Debug Clear buttons.
- Never enter credentials. Stop and ask the user for any login, pairing code,
  2FA, captcha or other human-only step.
- A GPU hang can reboot the phone. The runner detects faults, stops the RADV
  run and health-checks the device with Samsung's driver.
- Do not install WSL, enable OS features or change host security settings.
  Provide commands for the user if such a change is necessary.

## Documentation and token discipline

- Update `docs/PROGRESS.md` after each significant advance, including the
  command/check performed, result path or hash, and unresolved risk.
- Keep `docs/HANDOFF.md` as a concise current-state snapshot when a handoff is
  useful; do not duplicate the full progress history there.
- Prefer targeted `grep`/reads and existing scripts over dumping large result
  trees. Do not reread unchanged history or launch agents for routine work.
- Separate measured energy from USB charging, temperature and voltage readings.
  Report frame-time stability, memory pressure and rendering defects alongside
  FPS.
- Stay clean-room: use GPL kernel sources, MIT/Mesa projects and device probes;
  never use decompiled proprietary Samsung code.
