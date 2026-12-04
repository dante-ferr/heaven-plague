"""Generate README preview images from the GameMaker Studio 2.3 project files.

Usage (from the repository root):

    uv run --with pillow tools/make_previews.py

Reads sprite frames (sprites/<name>/<frame-uuid>.png, ordered by the
"frames" list in sprites/<name>/<name>.yy), tilesets and room tile layers,
and writes:

    docs/sprites.png            contact sheet of the main characters/bosses
    docs/kael.gif               Kael's idle / run / attack / shield animations
    docs/bosses.gif             idle loop of every boss
    docs/rm_arena_1.png         tile-layer render of arena 1
    docs/rm_arena_2.png         tile-layer render of arena 2

Nothing in the GameMaker project is modified.
"""

from __future__ import annotations

import json
import re
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent
DOCS = ROOT / "docs"
BG = (24, 20, 28, 255)
FG = (235, 225, 210, 255)


def load_yy(path: Path) -> dict:
    """GameMaker .yy files are JSON with trailing commas."""
    text = path.read_text(encoding="utf-8")
    text = re.sub(r",(\s*[}\]])", r"\1", text)
    return json.loads(text)


def sprite_frames(name: str) -> list[Image.Image]:
    folder = ROOT / "sprites" / name
    data = load_yy(folder / f"{name}.yy")
    frames = []
    for fr in data["frames"]:
        frame_id = fr["compositeImage"]["FrameId"]["name"]
        frames.append(Image.open(folder / f"{frame_id}.png").convert("RGBA"))
    return frames


def union_bbox(images: list[Image.Image]) -> tuple[int, int, int, int]:
    boxes = [im.getbbox() for im in images if im.getbbox()]
    if not boxes:
        return (0, 0, *images[0].size)
    return (
        min(b[0] for b in boxes),
        min(b[1] for b in boxes),
        max(b[2] for b in boxes),
        max(b[3] for b in boxes),
    )


def crop_all(images: list[Image.Image], pad: int = 2) -> list[Image.Image]:
    x0, y0, x1, y1 = union_bbox(images)
    w, h = images[0].size
    box = (max(0, x0 - pad), max(0, y0 - pad), min(w, x1 + pad), min(h, y1 + pad))
    return [im.crop(box) for im in images]


def upscale(im: Image.Image, k: int) -> Image.Image:
    return im.resize((im.width * k, im.height * k), Image.NEAREST)


def font(size: int = 14) -> ImageFont.ImageFont:
    try:
        return ImageFont.load_default(size=size)
    except TypeError:  # Pillow < 10.1
        return ImageFont.load_default()


def labelled(im: Image.Image, label: str, cell_w: int, cell_h: int) -> Image.Image:
    cell = Image.new("RGBA", (cell_w, cell_h + 22), BG)
    cell.alpha_composite(im, ((cell_w - im.width) // 2, (cell_h - im.height) // 2))
    d = ImageDraw.Draw(cell)
    f = font(13)
    tw = d.textlength(label, font=f)
    d.text(((cell_w - tw) / 2, cell_h + 3), label, fill=FG, font=f)
    return cell


def flatten(im: Image.Image) -> Image.Image:
    out = Image.new("RGBA", im.size, BG)
    out.alpha_composite(im)
    return out.convert("RGB")


def save_gif(frames: list[Image.Image], durations: list[int], path: Path) -> None:
    rgb = [flatten(f) for f in frames]
    rgb[0].save(
        path,
        save_all=True,
        append_images=rgb[1:],
        duration=durations,
        loop=0,
        disposal=2,
        optimize=False,
    )


# --------------------------------------------------------------------------
# Contact sheet
# --------------------------------------------------------------------------
SHEET = [
    ("spr_kael_a1", 0, "Kael (arena 1)"),
    ("spr_kael_a2", 0, "Kael (arena 2)"),
    ("spr_shield_guy", 0, "Shield Guy"),
    ("spr_harold", 0, "Harold"),
    ("spr_lead_kicker", 0, "Lead Kicker"),
    ("spr_googy", 0, "Googy"),
    ("spr_knight", 0, "Knight"),
    ("spr_hazel", 0, "Hazel"),
    ("spr_harold_axe_spin_attack", 0, "axe spin"),
    ("spr_lead_kicker_ball", 0, "kicker ball"),
    ("spr_googy_attack_ball", 0, "Googy ball"),
    ("spr_hazel_tree", 0, "Hazel tree"),
]


def contact_sheet() -> Path:
    cells = []
    for name, idx, label in SHEET:
        frames = sprite_frames(name)
        im = crop_all([frames[idx]], pad=1)[0]
        k = max(1, min(4, 112 // max(im.width, im.height)))
        cells.append((upscale(im, k), label))
    cw = max(c.width for c, _ in cells) + 16
    ch = max(c.height for c, _ in cells) + 16
    cols = 4
    rows = (len(cells) + cols - 1) // cols
    sheet = Image.new("RGBA", (cols * cw, rows * (ch + 22)), BG)
    for i, (im, label) in enumerate(cells):
        sheet.alpha_composite(labelled(im, label, cw, ch), ((i % cols) * cw, (i // cols) * (ch + 22)))
    out = DOCS / "sprites.png"
    flatten(sheet).save(out)
    return out


# --------------------------------------------------------------------------
# Animated GIFs
# --------------------------------------------------------------------------
# Frame ranges come from obj_kael/Step_0.gml (a_start / a_end per state).
# Frame duration approximates obj_entity/Step_2.gml:
#   image_speed = 500 / (3 * image_spd) at the sprite's 10 fps playback.
KAEL_ANIMS = [
    ("idle", 0, 3, 200),
    ("run", 4, 11, 150),
    ("attack", 14, 18, 100),
    ("shield", 12, 13, 75),
]


def ms_per_frame(image_spd: int, fps: float = 10.0) -> int:
    return int(round(1000 / (fps * 500 / (3 * image_spd))))


def animation_strip(clips: list[tuple[str, list[Image.Image], int]], scale: int, tick: int = 20) -> tuple[list[Image.Image], list[int]]:
    """Play several clips side by side, each looping at its own speed."""
    cropped = [(label, crop_all(frames), ms) for label, frames, ms in clips]
    cw = max(f[0].width for _, f, _ in cropped) * scale + 16
    ch = max(f[0].height for _, f, _ in cropped) * scale + 8
    total = 1
    for _, f, ms in cropped:
        total = max(total, len(f) * ms)
    # loop length = lcm-ish: repeat until every clip has played >= 2 times
    length = max(len(f) * ms * 2 for _, f, ms in cropped)
    out, durs = [], []
    last = None
    for t in range(0, length, tick):
        canvas = Image.new("RGBA", (cw * len(cropped), ch + 22), BG)
        for i, (label, frames, ms) in enumerate(cropped):
            fr = upscale(frames[(t // ms) % len(frames)], scale)
            canvas.alpha_composite(labelled(fr, label, cw, ch), (i * cw, 0))
        if last is not None and canvas.tobytes() == last.tobytes():
            durs[-1] += tick
            continue
        out.append(canvas)
        durs.append(tick)
        last = canvas
    return out, durs


def kael_gif() -> Path:
    frames = sprite_frames("spr_kael_a1")
    clips = [(label, frames[a : b + 1], ms_per_frame(spd)) for label, a, b, spd in KAEL_ANIMS]
    out, durs = animation_strip(clips, scale=3)
    path = DOCS / "kael.gif"
    save_gif(out, durs, path)
    return path


# Bosses all use scr_animation_lenght(0, 7, true) for their "stop" state
# (Hazel: frames 0-3); playback at the sprite's own speed.
BOSSES = [
    ("Shield Guy", "spr_shield_guy", 0, 7),
    ("Harold", "spr_harold", 0, 7),
    ("Lead Kicker", "spr_lead_kicker", 0, 7),
    ("Googy", "spr_googy", 0, 7),
    ("Knight", "spr_knight", 0, 7),
    ("Hazel", "spr_hazel", 0, 3),
]


def bosses_gif() -> Path:
    clips = []
    for label, spr, a, b in BOSSES:
        frames = sprite_frames(spr)[a : b + 1]
        clips.append((label, frames, 120))
    out, durs = animation_strip(clips, scale=2)
    path = DOCS / "bosses.gif"
    save_gif(out, durs, path)
    return path


# --------------------------------------------------------------------------
# Room previews (tile layers only; instances are spawned at runtime)
# --------------------------------------------------------------------------
TILE_INDEX_MASK = 0x7FFFF
TILE_MIRROR = 1 << 28
TILE_FLIP = 1 << 29
TILE_ROTATE = 1 << 30
TILE_EMPTY = 0x80000000


def tile_layers(layers: list[dict]) -> list[dict]:
    found = []
    for layer in layers:
        if layer["resourceType"] == "GMRTileLayer" and layer.get("visible", True):
            found.append(layer)
        found.extend(tile_layers(layer.get("layers", [])))
    return found


def render_room(name: str) -> Path:
    room = load_yy(ROOT / "rooms" / name / f"{name}.yy")
    w, h = room["roomSettings"]["Width"], room["roomSettings"]["Height"]
    canvas = Image.new("RGBA", (w, h), (0, 0, 0, 255))
    tileset_cache: dict[str, tuple[Image.Image, dict]] = {}
    # higher depth is drawn first (further back)
    for layer in sorted(tile_layers(room["layers"]), key=lambda l: -l["depth"]):
        ts_name = layer["tilesetId"]["name"]
        if ts_name not in tileset_cache:
            ts = load_yy(ROOT / "tilesets" / ts_name / f"{ts_name}.yy")
            img = sprite_frames(ts["spriteId"]["name"])[0]
            tileset_cache[ts_name] = (img, ts)
        img, ts = tileset_cache[ts_name]
        tw, th = ts["tileWidth"], ts["tileHeight"]
        cols = (img.width - ts["tilexoff"] + ts["tilehsep"]) // (tw + ts["tilehsep"])
        tiles = layer["tiles"]
        sw = tiles["SerialiseWidth"]
        data = tiles["TileSerialiseData"]
        for i, v in enumerate(data):
            if v == 0 or v & TILE_EMPTY:
                continue
            idx = v & TILE_INDEX_MASK
            if idx == 0:
                continue
            sx = ts["tilexoff"] + (idx % cols) * (tw + ts["tilehsep"])
            sy = ts["tileyoff"] + (idx // cols) * (th + ts["tilevsep"])
            tile = img.crop((sx, sy, sx + tw, sy + th))
            if v & TILE_MIRROR:
                tile = tile.transpose(Image.FLIP_LEFT_RIGHT)
            if v & TILE_FLIP:
                tile = tile.transpose(Image.FLIP_TOP_BOTTOM)
            if v & TILE_ROTATE:
                tile = tile.transpose(Image.ROTATE_270)
            canvas.alpha_composite(tile, ((i % sw) * tw, (i // sw) * th))
    path = DOCS / f"{name}.png"
    canvas.convert("RGB").save(path)
    return path


def main() -> None:
    DOCS.mkdir(exist_ok=True)
    for fn in (contact_sheet, kael_gif, bosses_gif):
        print("wrote", fn().relative_to(ROOT))
    for room in ("rm_arena_1", "rm_arena_2"):
        print("wrote", render_room(room).relative_to(ROOT))


if __name__ == "__main__":
    main()
