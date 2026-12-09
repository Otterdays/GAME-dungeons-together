#!/usr/bin/env python3
"""Dungeons Together — plant & flame pixel sprite generator.

Writes small fixed-palette sprites used as crossed-plane billboards in the
world dressing (grass, bush, flower, mushroom) and as the animated flame
frames for torches/campfires, plus a labelled preview PNG.
"""

from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parent.parent

PALETTE = {
    "1": (92, 140, 76),     # dark green
    "2": (120, 173, 92),    # mid green
    "3": (158, 199, 112),   # light green
    "p": (226, 122, 138),   # petal / berry pink
    "y": (240, 205, 92),    # flower center
    "r": (196, 92, 78),     # mushroom cap
    "l": (244, 236, 220),   # mushroom dots / light
    "s": (232, 218, 190),   # mushroom stem
    "f": (255, 158, 56),    # flame outer
    "c": (255, 224, 128),   # flame core
}

GRASS = [
    "...2...1..",
    ".1.2...1..",
    ".1.2.1.2..",
    ".11.2.1.2.",
    "..1.22.1..",
    "..1.1.22..",
    "...1.22...",
    "....11....",
]

BUSH = [
    "......222.....",
    "....2222222...",
    "...223222232..",
    "..22222222222.",
    ".22222p222222.",
    ".2122222222p2.",
    ".222122222222.",
    "..22222p2222..",
    "...12222221...",
    "....111111....",
]

FLOWER = [
    "...p...",
    "..pyp..",
    "...p...",
    "...1...",
    "...1...",
    "..21...",
    "...1...",
    ".2.1...",
    "...1...",
    "..11...",
]

MUSHROOM = [
    "..rrrr..",
    ".rlrrlr.",
    "rrrrrrrr",
    "...ss...",
    "...ss...",
    "...ss...",
]

FLAMES = [
    [   # frame 0 — upright
        "...f..",
        "..cf..",
        "..cff.",
        ".cfff.",
        ".cff..",
        "..ff..",
    ],
    [   # frame 1 — tip leans left
        "..f...",
        ".cf...",
        "..cff.",
        ".cfff.",
        ".cff..",
        "..ff..",
    ],
    [   # frame 2 — tip leans right
        "....f.",
        "...cf.",
        "..cff.",
        ".cfff.",
        ".cff..",
        "..ff..",
    ],
]

SPRITES = {
    "plants/grass_tuft": GRASS,
    "plants/bush": BUSH,
    "plants/flower": FLOWER,
    "plants/mushroom": MUSHROOM,
}


def validate(name, rows):
    from collections import Counter
    mode = Counter(len(r) for r in rows).most_common(1)[0][0]
    bad = [(i, len(r), r) for i, r in enumerate(rows) if len(r) != mode]
    assert not bad, f"{name}: rows off by width (want {mode}): {bad}"
    for r in rows:
        for ch in r:
            assert ch == "." or ch in PALETTE, f"{name}: unknown char {ch!r}"


def render(rows, scale):
    h, w = len(rows), len(rows[0])
    img = Image.new("RGBA", (w * scale, h * scale), (0, 0, 0, 0))
    px = img.load()
    for y, row in enumerate(rows):
        for x, ch in enumerate(row):
            if ch == ".":
                continue
            c = PALETTE[ch]
            for sy in range(scale):
                for sx in range(scale):
                    px[x * scale + sx, y * scale + sy] = (*c, 255)
    return img


def main():
    for name, rows in SPRITES.items():
        validate(name, rows)
    for i, rows in enumerate(FLAMES):
        validate(f"flame_{i}", rows)

    out = ROOT / "assets" / "sprites"
    for name, rows in SPRITES.items():
        path = out / f"{name}.png"
        path.parent.mkdir(parents=True, exist_ok=True)
        render(rows, 1).save(path)

    flame_dir = out / "flames"
    flame_dir.mkdir(parents=True, exist_ok=True)
    for i, rows in enumerate(FLAMES):
        render(rows, 1).save(flame_dir / f"flame_{i}.png")

    # preview
    scale = 10
    pad = 16
    items = [(name, rows) for name, rows in SPRITES.items()]
    items += [(f"flame_{i}", rows) for i, rows in enumerate(FLAMES)]
    max_w = max(len(r[0]) for _, r in items)
    max_h = max(len(r) for _, r in items)
    img = Image.new("RGBA", (len(items) * (max_w * scale + pad) + pad,
                             max_h * scale + pad * 2 + 18), (36, 40, 54, 255))
    d = ImageDraw.Draw(img)
    for i, (name, rows) in enumerate(items):
        x = pad + i * (max_w * scale + pad)
        img.alpha_composite(render(rows, scale), (x, pad))
        d.text((x, pad + max_h * scale + 4), name, fill=(225, 225, 235, 255))
    prev = Path("/tmp/opencode/dt_sprites")
    prev.mkdir(parents=True, exist_ok=True)
    img.save(prev / "plants_preview.png")
    print("wrote sprites to", out)
    print("wrote preview", prev / "plants_preview.png")


if __name__ == "__main__":
    main()