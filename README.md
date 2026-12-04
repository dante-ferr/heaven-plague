# Heaven Plague

> **Status: unfinished and abandoned.** *Heaven Plague* is a large project Dante
> started and later abandoned. It is **not a game jam entry**, it was **never
> published**, and there is **no playable build online**. To run it, open the
> project in **GameMaker Studio 2.3.1** (see [How to run](#how-to-run)).

## How to run

This is a **GameMaker Studio 2.3** project. GameMaker games can only be compiled
and run with the proprietary GameMaker IDE, so there is no `docker compose up`
for the game itself. Two things you can do:

**Open and play it in GameMaker**

1. Install GameMaker (the project was last saved with **GameMaker Studio 2.3.1,
   IDE 2.3.1.542**; see [Opening the project](#opening-the-project)).
2. Open `Heaven Plague.yyp`.
3. Press **F5** (Run). The game starts in `rm_arena_1` and jumps straight to the
   boss selected by `global.current_level` in `obj_general/Create_0.gml`. It is
   left at `5` (Hazel, the last boss, in `rm_arena_2`); set it to `0`–`4` to
   fight the other bosses.

**Regenerate the preview images (needs only [uv](https://docs.astral.sh/uv/))**

```sh
uv run --with pillow tools/make_previews.py
```

This reads the sprite, tileset and room files of the project and writes the
images in `docs/`. It does not modify the project.

---

![Kael animations](docs/kael.gif)

![Bosses](docs/bosses.gif)

## About the game

*Heaven Plague* is an unfinished top-down action **boss rush** prototype in pixel
art. The player controls **Kael**, a small knight with a sword and a round
shield, who fights a sequence of bosses one-on-one inside walled arenas. It was
never released (no build was published, see [Release](#release)).

What the code and assets show:

- **Hero, Kael** (`obj_kael`): 8-direction movement with inertia, sword
  attack, a shield that blocks while held, a dash with speed "ghost" trail
  (`scr_speed_ghost`), and an optional lock-on target that keeps Kael facing
  the boss (`spr_target`). HP bar and boss bar are drawn on the GUI layer
  (`obj_general`, `spr_boss_bar`, floating damage numbers in `obj_hp_display`).
- **Six bosses**, listed in order in `obj_general/Create_0.gml`:
  1. **Shield Guy** – a heavy armoured enemy with a shield and a wind attack.
  2. **Harold** – horned axe warrior with axe swing, ground slam and spin attacks.
  3. **Lead Kicker** – kicks a heavy ball, mega kick, back-off dashes.
  4. **Googy** – a jester who conjures exploding clones, throws magic balls and
     teleports after a mocking laugh.
  5. **Knight** – sword combos, shield attack, magic attack and spin attack.
  6. **Hazel** – a living hazel-tree boss in a second arena: axe attacks,
     roots and poisonous roots erupting from the ground, hazelnut bombs, a big
     root and tree attacks.
- **Two arenas**: `rm_arena_1` (a colosseum with grandstands, used for the first
  five bosses) and `rm_arena_2` (a grass island surrounded by water, with
  cloud reflections drifting on the water and falling leaves, for Hazel).
- **Game-feel systems**: camera shake (`scr_camera_shake`), hit flash shader
  (`shd_flash`), knock-back (`scr_push`), stun (`scr_stun`), dirt dust, blood
  and metal particles, depth sorting by Y (`scr_depth_set`), per-frame animation
  timing (`obj_entity`), weighted random AI state changes
  (`scr_state_change_chance`) and a parent-object hierarchy
  (`obj_entity` → `obj_enemy_dad`, `obj_attack_dad` → `obj_sword_attack_dad`).
- A virtual on-screen joystick (`obj_joystick`) exists but is disabled in code,
  which suggests a mobile version was considered.
- `notes/To do` (in Portuguese) is the developer's to-do list: fix an
  animation bug, a "ghost dash" bug on Kael and improve Harold's jump attack.

### Controls

Read from `objects/obj_kael/Step_0.gml`:

| Key | Action |
| --- | --- |
| Numpad **8 / 4 / 5 / 6** | Move up / left / down / right (diagonals allowed). The arrow keys are present but commented out. |
| **Z** | Sword attack |
| **X** (hold) | Raise shield; release to lower it |
| **C** | Dash |
| **Space** | Toggle lock-on target on the boss |

### Screenshots

Sprite contact sheet (first frame of each main sprite, scaled up with
nearest-neighbour):

![Sprites](docs/sprites.png)

Arena tile layers rendered from the room files (characters, audience and other
instances are spawned at run time and are not shown):

| Arena 1 – colosseum | Arena 2 – Hazel's island |
| --- | --- |
| ![Arena 1](docs/rm_arena_1.png) | ![Arena 2](docs/rm_arena_2.png) |

## Opening the project

- **Format**: GameMaker Studio 2.3 project (`Heaven Plague.yyp`, JSON with
  trailing commas, `"resourceVersion": "1.4"`, `MetaData.IDEVersion
  "2.3.1.542"`). Resources are in the 2.3 layout (`sprites/<name>/<name>.yy`
  plus frame PNGs, `objects/<name>/*.gml`, scripts as 2.3 `function`s,
  sequences and animation curves).
- **Recommended IDE**: GameMaker Studio 2 **v2.3.1** (runtime 2.3.1.x), which
  opens it without conversion.
- **Newer GameMaker** (2022.x, LTS or later) can also open it, but will upgrade
  the project files in place the first time; work on a copy or a separate
  branch if you want to keep the original format.
- The target platform options in `options/` are the GameMaker defaults
  (Windows, macOS, Linux, Android, iOS, tvOS, Amazon Fire). No extensions,
  sounds or included files are used, so no extra downloads are needed.

## Release

Not published. The developer's GameJolt profile
([@Aaroneye](https://gamejolt.com/@Aaroneye)) lists four games (*The Harvest
Guardian*, *Bird Hunter*, *Useless Boxbot*, *Spaceship Eater*); *Heaven Plague*
is not among them, and a GameJolt search for the title finds nothing from this
developer.

## History (pre-AI project)

Dante developed *Heaven Plague* around 2020 – early 2021 (see
[Development period](#development-period)), when he was 14–15 years old, before
high school; he entered IFBA Campus Seabra (Técnico em Informática integrado) in
2022. He had started programming on 21 November 2018 with a GameMaker course.
The project predates AI coding assistants (ChatGPT launched on 30 November
2022), so all of its code was written without AI assistance.

## Development period

Estimated: **second half of 2020 (roughly Aug 2020 – early 2021)**. Evidence:

| Evidence | What it says |
| --- | --- |
| `Heaven Plague.yyp` → `MetaData.IDEVersion: "2.3.1.542"`, `resourceVersion: "1.4"` | The project was last saved with GameMaker Studio 2.3.1, the stable release from late 2020 (before 2.3.2 in early 2021). |
| Older backup copy of the project → `IDEVersion: "2.3.0.529"`, `resourceVersion: "1.3"` | An earlier state was saved with GameMaker Studio 2.3.0, released in August 2020. So work was already under way on 2.3.0 and continued after the move to 2.3.1. |
| Every script uses the 2.3 `function` syntax and the project uses sequences and animation curves | Features introduced in GameMaker 2.3 (Aug 2020); consistent with the dates above. |
| GameJolt | No page for this game, so there is no publish date. The developer's previous release, *Useless Boxbot*, was published on 2020-06-22. |
| `options/windows`: `"(c) 2018 CompanyName"` | GameMaker template default text, **not** evidence of a 2018 date. |
| Embedded file metadata | The sprite PNGs carry no `tIME`/`tEXt` chunks, the project has no audio files, and the only version strings are the two `IDEVersion` values above, so nothing gives a more precise date. |
| File modification times | All are from a 2025 copy of the folder, so they say nothing about when the game was made. |

## Repository notes

- The first commit (tag `original-pre-cv`) is the project folder imported as it
  was found locally.
- That folder was missing the files of eight resources it references (Hazel's
  sprite frames, `scr_dash`, three Hazel attack objects, two sprites and a
  sequence), so GameMaker could not open it cleanly. A separate `fix(run):`
  commit restores them, unchanged, from an older local backup of the same
  project. No existing file was edited.
- `tools/make_previews.py` and `docs/` were added later for this README.
