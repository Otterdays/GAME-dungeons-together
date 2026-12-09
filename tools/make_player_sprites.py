#!/usr/bin/env python3
"""Dungeons Together — adventurer sprite generator.

Composes a chibi adventurer (4 directions x idle/walk, walk = 4 frames)
on a 16x24 grid from rectangle-drawn parts, auto-outlines the silhouette,
then:
  1. writes preview PNGs so the art can be eyeballed without booting Godot,
  2. emits resources/player/adventurer.gd — a GDScript data module that
     rebuilds the sprite sheet at runtime with the player's tint color.

Role chars:
  .  transparent        o  outline (auto-generated)
  s  skin               S  skin shadow
  h  hair               H  hair shadow
  t  tunic (tint)       T  tunic shadow
  a  hat (dark tint)    A  hat shadow
  b  boot               m  leggings
  B  leather (belt/pack) g  gold buckle
  p  scarf              v  leaf sprig
  e  eye                w  soft highlight
"""

from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parent.parent
W, H = 16, 24

# ---------------------------------------------------------------- palette --

BASE_COLORS = {
    ".": None,
    "o": (32, 36, 47),
    "s": (246, 201, 160),
    "S": (214, 154, 112),
    "h": (124, 79, 49),
    "H": (93, 58, 35),
    "b": (110, 72, 48),
    "m": (69, 74, 94),
    "B": (122, 82, 50),
    "g": (233, 194, 92),
    "p": (222, 92, 82),    # scarf
    "v": (110, 190, 95),   # leaf sprig
    "e": (32, 36, 47),
    "w": (255, 240, 214),
}


def tint_roles(tint):
    r, g, b = tint

    def clamp(v):
        return max(0, min(255, int(v)))

    return {
        "t": (r, g, b),
        "T": (clamp(r * 0.72), clamp(g * 0.72), clamp(b * 0.72)),
        "a": (clamp(r * 0.55), clamp(g * 0.55), clamp(b * 0.55)),
        "A": (clamp(r * 0.42), clamp(g * 0.42), clamp(b * 0.42)),
    }


def color_for(ch, tint):
    roles = tint_roles(tint)
    if ch in roles:
        return roles[ch]
    return BASE_COLORS.get(ch)


# ---------------------------------------------------------------- canvas ---

def blank():
    return [["."] * W for _ in range(H)]


def rect(grid, x0, y0, x1, y1, ch):
    for y in range(y0, y1 + 1):
        if 0 <= y < H:
            for x in range(x0, x1 + 1):
                if 0 <= x < W:
                    grid[y][x] = ch


def px(grid, x, y, ch):
    if 0 <= x < W and 0 <= y < H:
        grid[y][x] = ch


def auto_outline(grid):
    """Add a 1px 'o' outline around every filled pixel group."""
    filled = [[c != "." for c in row] for row in grid]
    out = [row[:] for row in grid]
    for y in range(H):
        for x in range(W):
            if filled[y][x]:
                continue
            for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                nx, ny = x + dx, y + dy
                if 0 <= nx < W and 0 <= ny < H and filled[ny][nx]:
                    out[y][x] = "o"
                    break
    return out


def mirror_grid(grid):
    return [row[::-1] for row in grid]


# ---------------------------------------------------------------- parts ----
# Heads occupy y1..y10, torsos y11..y17, legs y18..y22 (boots y21..y22).
# Composition applies a bob offset to head+torso; legs stay planted.

def _hat(g, leaf=True):
    rect(g, 6, 1, 9, 1, "a")           # crown top
    rect(g, 5, 2, 10, 2, "a")
    px(g, 6, 2, "w")                   # highlight
    if leaf:
        px(g, 10, 2, "v")              # leaf sprig
        px(g, 11, 1, "v")
    rect(g, 4, 3, 11, 3, "a")
    rect(g, 3, 4, 12, 4, "a")          # brim
    return g


def head_down():
    g = blank()
    _hat(g)
    rect(g, 4, 5, 11, 5, "h")          # fringe
    rect(g, 4, 6, 11, 9, "s")          # face
    rect(g, 4, 6, 4, 8, "h")           # side hair
    rect(g, 11, 6, 11, 8, "h")
    rect(g, 6, 7, 6, 8, "e")           # 2px-tall eyes
    rect(g, 9, 7, 9, 8, "e")
    rect(g, 7, 9, 8, 9, "S")           # mouth
    rect(g, 5, 10, 10, 10, "s")        # chin
    return g


def head_up():
    g = blank()
    _hat(g)
    rect(g, 4, 5, 11, 9, "h")          # back of hair
    rect(g, 5, 8, 10, 8, "H")          # hair shading
    rect(g, 5, 10, 10, 10, "H")
    return g


def head_side():
    """Faces LEFT (front = -x). Right frames are mirrored at emit time."""
    g = blank()
    rect(g, 6, 1, 9, 1, "a")
    rect(g, 5, 2, 10, 2, "a")
    px(g, 6, 2, "w")
    px(g, 10, 2, "v")
    px(g, 11, 1, "v")
    rect(g, 4, 3, 11, 3, "a")
    rect(g, 2, 4, 12, 4, "a")          # brim juts forward
    rect(g, 4, 5, 11, 5, "h")
    rect(g, 4, 6, 11, 9, "s")
    rect(g, 11, 6, 11, 9, "h")         # back hair
    rect(g, 6, 7, 6, 8, "e")           # one eye, toward the front
    rect(g, 5, 9, 6, 9, "S")           # mouth at the front
    rect(g, 6, 10, 9, 10, "s")         # chin
    return g


def _scarf(g, tail_x=10):
    rect(g, 4, 11, 11, 11, "p")
    px(g, tail_x, 12, "p")
    px(g, tail_x, 13, "p")


def torso_down():
    g = blank()
    rect(g, 4, 12, 11, 12, "T")        # shoulders
    rect(g, 5, 13, 10, 15, "t")        # body
    rect(g, 4, 13, 4, 15, "T")         # arms
    rect(g, 11, 13, 11, 15, "T")
    rect(g, 5, 16, 10, 16, "B")        # belt
    rect(g, 7, 16, 8, 16, "g")         # buckle
    px(g, 4, 16, "s")                  # hands
    px(g, 11, 16, "s")
    rect(g, 5, 17, 10, 17, "T")        # hem
    _scarf(g)
    return g


def torso_up():
    g = blank()
    rect(g, 4, 12, 11, 12, "T")
    rect(g, 5, 13, 10, 15, "t")
    rect(g, 4, 13, 4, 15, "T")         # arms
    rect(g, 11, 13, 11, 15, "T")
    rect(g, 6, 12, 9, 12, "b")         # backpack flap
    rect(g, 6, 13, 9, 15, "B")         # backpack
    rect(g, 7, 14, 8, 14, "b")         # pack strap detail
    rect(g, 5, 16, 10, 16, "B")        # belt
    rect(g, 7, 16, 8, 16, "g")
    px(g, 4, 16, "s")
    px(g, 11, 16, "s")
    rect(g, 5, 17, 10, 17, "T")
    _scarf(g, -1)                      # band only, tail is at the front
    return g


def torso_side(arm_row=15):
    """Faces LEFT. Near arm hangs at x5..x6; hand at `arm_row`; pack behind."""
    g = blank()
    rect(g, 4, 12, 11, 12, "T")
    rect(g, 4, 13, 11, 15, "t")
    rect(g, 11, 13, 11, 15, "T")       # far arm shadow
    rect(g, 5, 13, 6, arm_row - 1, "T")  # near arm
    rect(g, 5, arm_row, 6, arm_row, "s")  # hand
    rect(g, 4, 16, 11, 16, "B")        # belt
    rect(g, 7, 16, 8, 16, "g")         # buckle
    rect(g, 5, 17, 10, 17, "T")        # hem
    rect(g, 12, 12, 13, 15, "B")       # backpack
    rect(g, 12, 12, 13, 12, "b")       # pack flap
    _scarf(g, tail_x=5)                # tail hangs at the front
    return g


def legs_down_idle():
    g = blank()
    rect(g, 5, 17, 6, 20, "m")
    rect(g, 9, 17, 10, 20, "m")
    rect(g, 4, 21, 6, 22, "b")
    rect(g, 9, 21, 11, 22, "b")
    return g


def legs_down_walk(phase):
    g = blank()
    if phase == 0:
        # spread stride
        rect(g, 4, 17, 5, 20, "m")
        rect(g, 10, 17, 11, 20, "m")
        rect(g, 3, 21, 5, 22, "b")
        rect(g, 10, 21, 12, 22, "b")
    elif phase == 1:
        # passing: legs together, left boot lifted
        rect(g, 6, 17, 9, 20, "m")
        rect(g, 5, 20, 7, 21, "b")     # lifted boot
        rect(g, 8, 21, 10, 22, "b")
    elif phase == 2:
        # spread stride, right boot lifted (step feel)
        rect(g, 4, 17, 5, 20, "m")
        rect(g, 10, 17, 11, 19, "m")
        rect(g, 3, 21, 5, 22, "b")
        rect(g, 10, 20, 12, 21, "b")   # lifted boot
    else:
        # passing: legs together, right boot lifted
        rect(g, 6, 17, 9, 20, "m")
        rect(g, 5, 21, 7, 22, "b")
        rect(g, 8, 20, 10, 21, "b")    # lifted boot
    return g


def legs_side_idle():
    g = blank()
    rect(g, 6, 17, 9, 20, "m")
    rect(g, 4, 21, 9, 22, "b")         # boot points forward (left)
    return g


def legs_side_walk(phase):
    g = blank()
    if phase == 0:
        # big stride: front leg (left) extended, back leg trailing
        rect(g, 4, 17, 5, 20, "m")
        rect(g, 10, 17, 11, 20, "m")
        rect(g, 3, 21, 6, 22, "b")
        rect(g, 9, 21, 12, 22, "b")
    elif phase == 1:
        # passing: legs under body, front boot lifted slightly
        rect(g, 6, 17, 9, 20, "m")
        rect(g, 4, 20, 7, 21, "b")     # lifted front boot
        rect(g, 7, 21, 10, 22, "b")
    elif phase == 2:
        # plant + trail: front leg planted, back leg bent up behind
        rect(g, 5, 17, 6, 20, "m")
        rect(g, 10, 17, 11, 19, "m")
        rect(g, 4, 21, 7, 22, "b")
        rect(g, 10, 20, 12, 21, "b")   # trailing boot lifted
    else:
        # passing: legs together, back boot lifted
        rect(g, 6, 17, 9, 20, "m")
        rect(g, 5, 21, 8, 22, "b")
        rect(g, 8, 20, 11, 21, "b")    # lifted boot
    return g


# ------------------------------------------------------------ composition --

def compose(direction, state, frame):
    if direction == "side":
        head = head_side()
        torso = torso_side(arm_row=14 if state == "walk" and frame in (0, 2) else 15)
        legs = legs_side_walk(frame) if state == "walk" else legs_side_idle()
    elif direction == "up":
        head = head_up()
        torso = torso_up()
        legs = legs_down_walk(frame) if state == "walk" else legs_down_idle()
    else:
        head = head_down()
        torso = torso_down()
        legs = legs_down_walk(frame) if state == "walk" else legs_down_idle()

    bob = 0
    if state == "walk":
        bob = -1 if frame in (1, 3) else 0
    else:
        bob = 0 if frame == 0 else -1

    g = blank()
    for y in range(H):
        for x in range(W):
            if legs[y][x] != ".":
                g[y][x] = legs[y][x]
    for y in range(H):
        for x in range(W):
            if torso[y][x] != ".":
                yy = y + bob
                if 0 <= yy < H:
                    g[yy][x] = torso[y][x]
            if head[y][x] != ".":
                yy = y + bob
                if 0 <= yy < H:
                    g[yy][x] = head[y][x]
    return ["".join(row) for row in auto_outline(g)]


def build_frames():
    frames = {}
    for direction in ("down", "up", "side"):
        frames[f"{direction}_idle"] = [compose(direction, "idle", i) for i in range(2)]
        frames[f"{direction}_walk"] = [compose(direction, "walk", i) for i in range(4)]
    frames["right_idle"] = [mirror_grid(f) for f in frames["side_idle"]]
    frames["right_walk"] = [mirror_grid(f) for f in frames["side_walk"]]
    return frames


# ------------------------------------------------------------- rendering ---

def render_frame(frame, tint, scale=1):
    img = Image.new("RGBA", (W * scale, H * scale), (0, 0, 0, 0))
    px_map = img.load()
    roles = tint_roles(tint)
    for y in range(H):
        for x in range(W):
            ch = frame[y][x]
            c = roles.get(ch) if ch in roles else BASE_COLORS.get(ch)
            if c is None:
                continue
            for sy in range(scale):
                for sx in range(scale):
                    px_map[x * scale + sx, y * scale + sy] = (*c, 255)
    return img


def render_sheet(frames, tint, scale=4):
    order = list(frames.keys())
    max_cols = max(len(frames[k]) for k in order)
    pad = 10
    img = Image.new("RGBA", (max_cols * (W * scale + pad) + pad,
                             len(order) * (H * scale + pad + 14) + pad),
                     (36, 40, 54, 255))
    d = ImageDraw.Draw(img)
    for r, key in enumerate(order):
        for c, frame in enumerate(frames[key]):
            x = pad + c * (W * scale + pad)
            y = pad + r * (H * scale + pad + 14)
            img.alpha_composite(render_frame(frame, tint, scale), (x, y))
            d.text((x + 2, y + H * scale + 2), f"{key}[{c}]", fill=(220, 220, 230, 255))
    return img


# ------------------------------------------------------------- GDScript ----

def emit_gdscript(frames, out_path):
    order = list(frames.keys())
    lines = [
        "# Generated by tools/make_player_sprites.py — do not edit by hand.",
        "## Adventurer pixel-art data: 16x24 cells stored as role-char rows.",
        "## Roles: o outline, s/S skin, h/H hair, t/T tunic, a/A hat, b boot,",
        "##        m leggings, B belt/pack, g gold, p scarf, v leaf, e eye, w highlight.",
        "extends RefCounted",
        "",
        "const CELL_W := 16",
        "const CELL_H := 24",
        "",
        "const ROW_ORDER: Array[String] = [",
    ]
    for key in order:
        lines.append(f'\t"{key}",')
    lines += [
        "]",
        "",
        "const FRAMES: Dictionary = {",
    ]
    for key in order:
        lines.append(f'\t"{key}": [')
        for frame in frames[key]:
            lines.append("\t\t[" + ", ".join(f'"{r}"' for r in frame) + "],")
        lines.append("\t],")
    lines += [
        "}",
        "",
        "",
        "static func build_sheet(tint: Color) -> Image:",
        "\tvar img := Image.create_empty(CELL_W * 4, CELL_H * ROW_ORDER.size(), false, Image.FORMAT_RGBA8)",
        "\tvar roles := _roles(tint)",
        "\tfor row_i in ROW_ORDER.size():",
        "\t\tvar key: String = ROW_ORDER[row_i]",
        "\t\tvar y0 := row_i * CELL_H",
        "\t\tfor col in FRAMES[key].size():",
        "\t\t\tvar frame: Array = FRAMES[key][col]",
        "\t\t\tfor fy in range(CELL_H):",
        "\t\t\t\tvar line: String = frame[fy]",
        "\t\t\t\tfor fx in range(CELL_W):",
        "\t\t\t\t\tvar ch := line[fx]",
        "\t\t\t\t\tif ch == \".\":",
        "\t\t\t\t\t\tcontinue",
        "\t\t\t\t\timg.set_pixel(col * CELL_W + fx, y0 + fy, roles.get(ch, Color.MAGENTA))",
        "\treturn img",
        "",
        "",
        "static func _roles(tint: Color) -> Dictionary:",
        """\treturn {
\t\t"o": Color(0.125, 0.141, 0.184),
\t\t"s": Color(0.965, 0.788, 0.627),
\t\t"S": Color(0.839, 0.604, 0.439),
\t\t"h": Color(0.486, 0.310, 0.192),
\t\t"H": Color(0.365, 0.227, 0.137),
\t\t"t": tint,
\t\t"T": tint.darkened(0.28),
\t\t"a": tint.darkened(0.45),
\t\t"A": tint.darkened(0.58),
\t\t"b": Color(0.431, 0.282, 0.188),
\t\t"m": Color(0.271, 0.290, 0.369),
\t\t"B": Color(0.478, 0.322, 0.196),
\t\t"p": Color(0.871, 0.361, 0.322),
\t\t"v": Color(0.431, 0.745, 0.373),
\t\t"g": Color(0.914, 0.761, 0.361),
\t\t"e": Color(0.125, 0.141, 0.184),
\t\t"w": Color(1.0, 0.941, 0.839),
\t}""",
        "",
        "",
        "static func frame_rect(row_key: String, frame_index: int) -> Rect2:",
        """\tvar row_index := ROW_ORDER.find(row_key)
\tvar col: int = frame_index % FRAMES[row_key].size()
\treturn Rect2(col * CELL_W, row_index * CELL_H, CELL_W, CELL_H)""",
        "",
    ]
    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text("\n".join(lines), encoding="utf-8")


# ------------------------------------------------------------------ main ---

def main():
    out_dir = Path("/tmp/opencode/dt_sprites")
    out_dir.mkdir(parents=True, exist_ok=True)

    frames = build_frames()

    tints = {
        "gold": (245, 197, 84),
        "teal": (105, 194, 163),
        "red": (232, 120, 115),
        "purple": (148, 143, 227),
    }
    for name, tint in tints.items():
        render_sheet(frames, tint, scale=5).save(out_dir / f"sheet_{name}.png")

    # close-up strip of representative frames
    picks = [("down_idle", 0), ("down_walk", 1), ("up_idle", 0),
             ("side_idle", 0), ("side_walk", 0), ("side_walk", 2), ("right_walk", 1)]
    scale = 12
    big = Image.new("RGBA", (len(picks) * (W * scale + 12) + 12, H * scale + 40),
                    (36, 40, 54, 255))
    d = ImageDraw.Draw(big)
    for i, (key, idx) in enumerate(picks):
        img = render_frame(frames[key][idx], tints["gold"], scale)
        x = 12 + i * (W * scale + 12)
        big.alpha_composite(img, (x, 8))
        d.text((x, H * scale + 14), f"{key}[{idx}]", fill=(230, 230, 240, 255))
    big.save(out_dir / "big_preview.png")

    emit_gdscript(frames, ROOT / "resources" / "player" / "adventurer.gd")
    print("wrote previews to", out_dir)
    print("wrote", ROOT / "resources" / "player" / "adventurer.gd")


if __name__ == "__main__":
    main()