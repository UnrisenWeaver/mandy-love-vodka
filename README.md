# Mandy Love: VODKA-ready

**Play the whole game as Mandy, in place of Lucia**: gameplay, missions and cutscenes. One file, no menu, nothing to set up.

*Français plus bas.*

Mandy Love is a Mandy-only build of the [Protagonist Swap Mod](https://github.com/Sweet-Victory/protagonist-swap-mod) alpha 2.0, maintained by **DeathWeaver**. This build keeps only Mandy and starts with her on.

## Compatibility

Supports the Xbox version of the game, **build 1.0.2.1 only**. The mod hooks game code for this exact build; other game versions are not supported.

| Runner | How it loads |
|---|---|
| **VODKA** | `mandy-love.asi` in the `mods` folder next to `vodka.exe` (enable it in the launcher's **Mods** page; native mods must be enabled) |
| **Any runner with [VISE](https://github.com/letilav0/VISE)** (VIctory, ReVIctory, Vesper, LARPSLOP, Foxhound, OceanDrive, Ignition, CNF, LarpCity, GIMZZY/Causeway, Darner...) | `mandy-love.asi` in VISE's `plugins` folder |
| **larp runners** (LarpCity, CNF, GIMZZY/Causeway, larp-amd...) | `winmm.dll` next to `larp.exe` |
| **Darner** | `mandy-love.dll` in Darner's `mods` folder |

The mod finds the game in memory by itself, so it does not depend on the runner. No game files are included; you need your own copy.

## Updates in this build

- Added native VODKA support: `Install.cmd` detects `vodka.exe` and installs `mandy-love.asi` into VODKA's `mods` folder. No VISE or `winmm.dll` proxy is needed for this route.
- Added VODKA setup instructions: enable Mandy Love on the launcher's **Mods** page, keep native mods enabled, and check **Console** for loading errors.
- Kept the existing VISE plugin, larp `winmm.dll`, and Darner mods-folder installation methods.
- Updated the project title to identify this VODKA-ready build. The supported game build remains 1.0.2.1.

## What it does

- **Lucia is Mandy** everywhere the game shows Lucia: in the world, in missions, in cutscenes. Mandy keeps Lucia's moves, phone and missions.
- **Swap places is on:** in the scenes where Mandy appears as herself, the game shows Lucia in her place, so Mandy is never there twice.
- **Mandy in Lucia's clothes:** Mandy wears the outfits the game gives Lucia (the save's, the story's: the orange jumpsuit in prison...), in game and in cutscenes, with her own face, hair and body. Which pieces are clothes comes from the Z-ROX item tables (KLVS and Z-ROX), as in the Modmee Character Editor.
- **`=`: naked.** Press `=` in game to take Mandy's clothes off, again to put her outfit back on (as the Modmee Character Editor's Naked switch, with the Z-ROX tables).
- **Jason stays Jason.**
- **No menu, no list.** The original mod's F5 menu and its 312 characters are gone.
- Voices stay as they are.

## Install

1. Download this repository (green **Code** button, **Download ZIP**) and unzip it.
2. Drag your runner's folder (the one with its exe, or its `bin` folder) onto **`Install.cmd`**. Or double-click it and paste the folder's path. It picks the way in by itself: VODKA native mods first, then VISE, `larp.exe` or `darner.exe`.
3. Start the game as usual and load your save.
4. **Save, then load that save once.** After the change, the game's wardrobe only dresses Mandy after one load.

**By hand** (`mod\winmm.dll` and `mod\mandy-love.asi` are the same file under two names):

- **VODKA:** copy `mod\mandy-love.asi` into `mods` next to `vodka.exe`. In the VODKA launcher, enable it under **Mods** and ensure native mods are enabled. Check **Console** for load errors.
- **VISE:** copy `mod\mandy-love.asi` into the `plugins` folder next to `vise_core.dll`.
- **larp:** copy `mod\winmm.dll` next to `larp.exe` (in `bin\` for CNF and LarpCity).
- **Darner:** copy `mod\mandy-love.asi` into `%LOCALAPPDATA%\darner\mods` and rename it `mandy-love.dll`.
- **Another runner without VISE:** install [VISE](https://github.com/letilav0/VISE) into it first, then use the VISE way.

Installed twice (as `winmm.dll` and as a VISE plugin, say), only the first copy runs; the log says so. `protagonist-swap.ini` and `protagonist-swap.log` are next to the copy that runs.

Only one mod can sit next to `larp.exe` as `winmm.dll`. Do not use it with the full Protagonist Swap Mod, The Vicky Mod or Menyoo's "Wear Appearance Mode": they change the same things.

## Settings (optional)

At the first start the mod writes `protagonist-swap.ini` next to its own file (`winmm.dll`, `mandy-love.asi` or `mandy-love.dll`). It is read again every second while the game runs: edit, save, it applies.

| Line | What it does |
|---|---|
| `lucia_look = 0` | Mandy's own outfit, from `0` to `8`. |
| `wardrobe = on` | `on`: the game's wardrobe, barber and shops dress Mandy. `off`: she always wears the outfit above. |
| `lucia_clothes = on` | `on`: Lucia's own outfits go on Mandy, clothes only (needs `wardrobe = on`). `off`: Mandy's own outfit in their place. |
| `swap_places = on` | `off`: Mandy's own story scenes show her twice. |
| `mod = on` | `off`: Lucia is Lucia again. |

## Removing the mod

A save made as Mandy keeps her clothes as Lucia's outfit. Before deleting the file:

1. Set `mod = off` in `protagonist-swap.ini`.
2. Save the game, then load that save once.
3. Play as Lucia and as Jason once each, then save again and quit.
4. Delete the mod's file (`winmm.dll`, `mandy-love.asi` or `mandy-love.dll`) and `protagonist-swap.ini`.

## Problems

Send `protagonist-swap.log` (next to the mod's file). A good start says:

```
Protagonist Swap alpha 2.0 (Mandy-only build: Mandy in place of Lucia, no menu) loaded as winmm.dll
game found at 0x... (game_scarlett_master.exe 1.0.2.1)
5 hooks placed (dress, build, repeat filter, session, every frame)
```

As a VISE plugin, the first line is `loaded by VISE as a plugin`, then `... loaded from a mods folder`.

Tested so far, on LarpCity v1.2.4 (NVIDIA): as `winmm.dll`, Mandy in place of Lucia in game; as a VISE 0.3.1 plugin, it loads and places its hooks. For VODKA, native `.asi` installation is supported and the installer copy has been verified; in-game behavior has not yet been confirmed. The upstream mod's known issues apply too: see its [README](https://github.com/Sweet-Victory/protagonist-swap-mod#known-issues).

## Build from source

```
cd source
cargo build --release
```

The output `source\target\release\protagonist_swap.dll` is `mod\winmm.dll` and `mod\mandy-love.asi`. What changed from upstream is listed in `source\README.txt`.

## Licence and credits

GPL-3.0-or-later (see `LICENSE`), like the mod it comes from. The complete source is in `source\`.

**Author and sole current contributor:** DeathWeaver.

Third-party source attributions:

- **Protagonist Swap Mod** by [Sweet-Victory](https://github.com/Sweet-Victory/protagonist-swap-mod): everything this mod does.
- Its hook mechanism is ported from Darner (`callhook`, by TrustNo1 and Darner's contributors).
- Model keys from Menyoo DX12 3.1.0's names.json (MIT).
- **KLVS and Z-ROX**: the item tables in `source\src\zrox.rs` (which pieces are clothes and which are face, hair and body), GPL-3.0-or-later; see `source\NOTICE-Z-ROX.md`.
- **[Modmee Character Editor](https://github.com/Modmee/modmee-character-editor)** (GPL-3.0): the way Lucia's clothes are put on another character, ported to Rust here.

---

## Français

**Joue tout le jeu avec Mandy à la place de Lucia** : en jeu, en mission et dans les cinématiques. Un seul fichier, pas de menu, rien à régler.

C'est une version « Mandy seule » du [Protagonist Swap Mod](https://github.com/Sweet-Victory/protagonist-swap-mod) alpha 2.0, maintenue par **DeathWeaver**. Cette version ne garde que Mandy et l'active d'office.

### Compatibilité

La version Xbox du jeu, **build 1.0.2.1 uniquement**. Le mod utilise des hooks propres à cette version ; les autres versions du jeu ne sont pas prises en charge.

VODKA charge `mandy-love.asi` depuis `mods` à côté de `vodka.exe` : active Mandy Love dans la page **Mods** du launcher et vérifie que les mods natifs sont activés. Les autres méthodes restent disponibles : plugin [VISE](https://github.com/letilav0/VISE), `winmm.dll` pour les runners larp et dossier `mods` de Darner.

### Changements de cette version

- Ajout du support natif de VODKA : `Install.cmd` détecte `vodka.exe` et installe `mandy-love.asi` dans le dossier `mods`, sans VISE ni proxy `winmm.dll`.
- Ajout des instructions d'activation dans le launcher VODKA et de vérification des erreurs dans **Console**.
- Conservation des installations VISE, larp et Darner.
- Nouveau titre pour identifier cette version compatible VODKA. La version du jeu prise en charge reste la 1.0.2.1.

L'installation de Mandy dans VODKA a été vérifiée, mais son fonctionnement en jeu n'a pas encore été confirmé.

**Installation**

1. Télécharge ce dépôt (**Code**, **Download ZIP**) et décompresse-le.
2. Glisse le dossier de ton runner (celui avec son exe, ou son dossier `bin`) sur **`Install.cmd`**. Il choisit tout seul : VODKA, puis VISE s'il est installé, sinon `larp.exe`, sinon `darner.exe`. Dans VODKA, active aussi le mod dans la page **Mods** et vérifie que les mods natifs sont activés. Un autre runner sans VISE : installe d'abord VISE dedans.
3. Lance le jeu, charge ta save, **sauvegarde puis recharge une fois** pour que la garde-robe habille Mandy.

**Réglages** dans `protagonist-swap.ini`, à côté du fichier du mod (créé au premier lancement, relu chaque seconde) : `lucia_look` (tenue de Mandy, 0 à 8), `wardrobe` (on/off), `lucia_clothes` (on : Mandy porte les tenues de Lucia, combinaison de prison comprise, avec son visage et ses cheveux ; off : sa propre tenue), `swap_places` (on/off), `mod = off` pour retrouver Lucia. **`=`** en jeu : Mandy nue, encore `=` pour la rhabiller.

**Désinstaller** : `mod = off`, sauvegarde, recharge, joue Lucia et Jason une fois chacun, sauvegarde, puis supprime le fichier du mod (`winmm.dll`, `mandy-love.asi` ou `mandy-love.dll`). Sinon ta save garde les vêtements de Mandy.

**Un problème ?** Envoie `protagonist-swap.log`.

**Auteur et seul contributeur actuel** : DeathWeaver. **Attributions tierces** : Sweet-Victory (Protagonist Swap Mod), **KLVS et Z-ROX** (tables d'objets, GPL-3.0, voir `source\NOTICE-Z-ROX.md`), [Modmee Character Editor](https://github.com/Modmee/modmee-character-editor) (GPL-3.0), Darner (`callhook`), Menyoo (names.json).
