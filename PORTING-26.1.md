# Create: Loconautics: 26.1.2 Fabric port log

Branch: `26.1-fabric` (from upstream `indev` at 2d88464, build 0.1.5-indev.462, 2026-12-08)
Target: Minecraft 26.1.2, Fabric, Create Fly 26.1.2-6.0.9-4
Remotes: `origin` = alec-scott/Create-Loconautics (fork), `upstream` = Creators-of-Locomotion/Create-Loconautics
Version scheme: `<upstream>+mc26.1.2-fabric.N` (`build_number` in gradle.properties)

## Licence

Code and data (recipes, tags, loot tables) are MIT. Art is All Rights Reserved:
`docs/icon.png`, everything under `src/main/resources/assets` and `src/generated/resources/assets`
(textures, models, blockstates, sounds, fonts, GUI art and lang files). The licence forbids
copying, redistributing or modifying it without written permission. Don't push asset changes
or publish a build without asking.

2026-12-09: the user says they have the author's permission for the art, so asset changes are
pushed normally. Still ask before any release.

## Building

```sh
export JAVA_HOME=~/.gradle/jdks/jdk-25.0.5+8   # Git Bash
./gradlew compileJava --continue
```

Needs local builds of `../Create-Fly` and `../create-aeronautics-fabric` (Sable, Simulated and
Aeronautics jars, paths in gradle.properties). The upstream NeoForge build files are kept in
`upstream-neoforge/` for reference.

## Dependencies

| Upstream (NeoForge 1.21.1) | Port |
|---|---|
| Create 6.0.10-280 | Create Fly 26.1.2-6.0.9-4 (local jar) |
| Sable 2.0.6 | Sable from our Aeronautics port, to be updated from 2.0.3 to 2.0.6 first (user decision 2026-12-09) |
| Create Simulated 1.3.2 | Simulated from our Aeronautics port, to be updated from 1.3.0 to 1.3.2 first |
| Veil 4.3.2 (optional client) | Not available; the Aeronautics port replaced Veil with vanilla rendering |
| Registrate | Relocated Registrate shim (copy from Steam 'n' Rails / Create Deco `port/registrate`) |
| CBC, Steam 'n' Rails, CC: Tweaked, JEI, Burnt, Curios | Optional compat; our CBC and Rails ports, Trinkets for Curios |

## Status

- [x] Fork, clone, branch, Loom skeleton, fabric.mod.json
- [ ] Registrate shim, import map, entrypoints (`@Mod` classes to Fabric initializers)
- [ ] NeoForge networking, events, capabilities, fluids/items to Fabric equivalents
- [ ] Sable 2.0.3 vs 2.0.6 API gap (two missing packages so far:
      `dev.ryanhcode.sable.neoforge.mixinhelper.compatibility.create.harvester`)
- [ ] Mixin target check against Create Fly / Sable / Simulated
- [ ] Data conversion (`porting-tools/convert_data_26.pl`)
- [ ] Optional compat
- [ ] Dedicated server boot, client checklist in `port-testing/`

## Session log

### 2026-12-09
- Forked, branched, wrote the skeleton. First compile: over 10,000 errors (javac cap), mostly
  Create Fly package moves (`com.simibubi.create` -> `com.zurrtum.create`, needs the Rails
  import map), NeoForge APIs, Catnip/Ponder/Flywheel.
  Sable and Simulated mostly resolve already.
