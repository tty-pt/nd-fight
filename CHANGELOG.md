## [1.0.5] - 2026-12-02

### Changed
- Updated README with full 9/9 platform install matrix and published updated software docs.

## [1.0.4] - 2026-12-02

### Added
- **Cross-Platform 9/9 Packaging (`Makefile`, `.github/workflows/ci.yml`)**:
  - Added Windows MinGW64 link flags (`-lstele`, `-Wl,--export-all-symbols`) and enabled Arch Linux (`pacman`), Windows (`winget` + Scoop), Android (`android-lib`), and iOS (`ios-lib` + SwiftPM XCFramework) packaging alongside `deb`, `apk`, `rpm`, `brew`, and `openbsd`.

### Changed
- **Portable `libstele/mk` Build Modernization (`Makefile`, `Doxyfile`, `.github/workflows/ci.yml`)**: Migrated to `include ttypt/include.mk` via Make search paths, dropped legacy `../mk` fallback, adopted `CFLAGS-LIB`/`CFLAGS-BIN` in `objects-set.mk`, updated `Doxyfile` `@INCLUDE` to `../libstele/mk/Doxyfile`, and added explicit `libstele` packaging dependencies in CI (`6a5994f`, `8c92b84`, `26d8a5a`, `f152e51`, `440a1fa`).
- Refactored stllog logging comments, removed add-prefix paths, and cleaned dependencies.

## [1.0.3]

- **Combat Target HUD Component (`ux/fight_ui.c`, `<nd/fight-ui.h>`)**:
  - Implemented `nd_fight_render_target_hud()` rendering floating HUD combat billboard driven by live target vitality gauge.
  - Adopted universal `BUD_DEFINE_STATE` and `BUD_SLOT_CONTRIBUTE` for combat target HUD slot registration.
- **Two-Header Architecture (`<nd/fight-types.h>`)**:
  - Extracted `<nd/fight-types.h>` defining combat types (`hit_t`) and removed `FIGHT_IMPL` preprocessor guards.
- **Documentation**:
  - Standardized README with man-src, art, and modder guide.

## [1.0.2]

- **The sibling `-I` lines are gone.** `CFLAGS += -I$(shell cd .. && pwd)/…`
  pointed at the axil-nd/nd sibling checkouts and only existed for a dev
  build: in CI those directories do not exist and every header comes from the
  installed packages named in `.github/workflows/ci.yml`. The build now
  resolves `<nd/…>` the way a packager sees it.
- **macOS: link with `-undefined dynamic_lookup`.** macOS `ld` rejects
  undefined symbols in a shared library, but `WARN` needs `stllog` — an
  engine-provided function pointer resolved at `dlopen` time (Linux allows
  this by default). `-undefined dynamic_lookup` is the Darwin equivalent, set
  as `LDFLAGS-libnd-fight-Darwin` so no other platform is affected.

## [1.0.0]

- **nd-fight is now an installable library rather than a build artifact of
  the engine.** It builds and installs exactly two files,
  `lib/libnd-fight.so` and `include/nd/fight.h`, following the same layout as
  `axil-tty` and `axil-auth`, and the same layout `nd-core` was converted to
  first. Previously `make` produced a `fight.so` named by the engine's
  `mods.load` and installed nothing. There is no `lib/nd-fight.so` symlink:
  `mods.load` names this module `libnd-fight`, the installed filename, and
  `module_load_path()` only appends `.so`.

- **The link line is libxylem alone.** `LDLIBS := -lxylem`; the engine is not
  linked. `NEEDED` is `libxylem.so` and `libc.so.6`.

- **Combat chains are declared in `<nd/fight.h>`.** `fighter_wt`,
  `on_will_attack`, `on_hit` (plus `fight_damage`, `fighter_attack`,
  `fighter_target`, `fighter_skel_add`, and the DECL-only `on_attack`,
  `on_did_attack`, `on_dodge`, `on_dodge_attempt`) are `XY_DECL`'d there, and
  the `hit_t` the chains carry is defined there too. This TU defines
  `FIGHT_IMPL` (and `MORTAL_IMPL`) because it `XY_IMPL`s the same names.
  `fighter_wt`, `on_will_attack` and `on_hit` are both implemented and called
  here, so they go through this module's own registered adapters via small
  `_chain` helpers.

- **`call_verb`/`call_verb_to` never existed** and are gone from the port;
  attack messages go out as `nd_printf` + `nd_rwrite` via `OBJ.location`.
  The old `on_icon` body is now a `core_icon_decorate` decorator.

- **Dropped the `nd-mod.mk` dependency.** `nd-mod.mk` has now been deleted.
