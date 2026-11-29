# Generates Android launcher/splash PNGs from the original branding palette.
# Pure standard library; no image packages required.
# Source palette and geometry: ../branding/logo.svg (kept unchanged).
import math
import os
import struct
import zlib

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RES = os.path.join(ROOT, "android", "app", "src", "main", "res")
MASTER = 576  # 192 px @ 3x supersampling

GREEN = (11, 93, 69)
DEEP = (6, 61, 45)
GOLD = (242, 216, 150)
CREAM = (255, 253, 246)
LINE = (11, 93, 69)


def mix(a, b, t):
    return tuple(int(round(a[i] + (b[i] - a[i]) * t)) for i in range(3))


def inside_round_rect(nx, ny, radius=0.22):
    r = radius
    cx = min(max(nx, r), 1 - r)
    cy = min(max(ny, r), 1 - r)
    return (nx - cx) ** 2 + (ny - cy) ** 2 <= r * r


def inside_poly(x, y, pts):
    inside = False
    j = len(pts) - 1
    for i in range(len(pts)):
        xi, yi = pts[i]
        xj, yj = pts[j]
        if (yi > y) != (yj > y):
            if x < (xj - xi) * (y - yi) / (yj - yi) + xi:
                inside = not inside
        j = i
    return inside


def dist_seg(px, py, ax, ay, bx, by):
    dx, dy = bx - ax, by - ay
    if dx == 0 and dy == 0:
        return math.hypot(px - ax, py - ay)
    t = max(0.0, min(1.0, ((px - ax) * dx + (py - ay) * dy) / (dx * dx + dy * dy)))
    return math.hypot(px - (ax + t * dx), py - (ay + t * dy))


LEFT = [(256, 356), (114, 340), (114, 206), (256, 222)]
RIGHT = [(256, 356), (398, 340), (398, 206), (256, 222)]
PAGE_LINES = [
    (142, 238, 222, 238), (142, 268, 212, 268), (142, 298, 200, 298),
    (290, 238, 370, 238), (300, 268, 370, 268), (310, 298, 368, 298),
]


def render_master():
    px = [[(0, 0, 0, 0) for _ in range(MASTER)] for _ in range(MASTER)]
    outer_r2 = (56 / 512) ** 2
    cut_r2 = (46 / 512) ** 2
    gold_stroke = 9 / 512
    center_stroke = 7 / 512

    for y in range(MASTER):
        ny = (y + 0.5) / MASTER
        for x in range(MASTER):
            nx = (x + 0.5) / MASTER
            if not inside_round_rect(nx, ny):
                continue
            color = mix(GREEN, DEEP, max(0.0, min(1.0, (nx + ny) / 2)))
            alpha = 255

            # Crescent (gold disc with offset cut-out)
            cdx, cdy = nx - 0.5, ny - (150 / 512)
            if cdx * cdx + cdy * cdy <= outer_r2:
                cut_dx, cut_dy = nx - (292 / 512), ny - (150 / 512)
                if cut_dx * cut_dx + cut_dy * cut_dy > cut_r2:
                    color, alpha = GOLD, 255

            # Open book pages
            sx, sy = nx * 512, ny * 512
            in_left = inside_poly(sx, sy, LEFT)
            in_right = inside_poly(sx, sy, RIGHT)
            if in_left or in_right:
                color, alpha = CREAM, 255
                poly = LEFT if in_left else RIGHT
                for i in range(len(poly)):
                    ax, ay = poly[i]
                    bx, by = poly[(i + 1) % len(poly)]
                    if dist_seg(sx, sy, ax, ay, bx, by) <= 9 / 2:
                        color = GOLD
                        break
            if any(dist_seg(sx, sy, *line) <= 2.5 for line in PAGE_LINES):
                color = mix(color, LINE, 0.55)
            if dist_seg(sx, sy, 256, 222, 256, 356) <= 7 / 2:
                color = GOLD
            px[y][x] = (color[0], color[1], color[2], alpha)
    return px


def downsample(px, size):
    factor = MASTER // size
    out = []
    for y in range(size):
        row = []
        for x in range(size):
            total = [0, 0, 0, 0]
            for dy in range(factor):
                for dx in range(factor):
                    c = px[y * factor + dy][x * factor + dx]
                    for i in range(4):
                        total[i] += c[i]
            n = factor * factor
            row.append(tuple(v // n for v in total))
        out.append(row)
    return out


def png_bytes(rows):
    h = len(rows)
    w = len(rows[0])
    raw = bytearray()
    for row in rows:
        raw.append(0)
        for r, g, b, a in row:
            raw.extend((r, g, b, a))

    def chunk(tag, data):
        c = struct.pack(">I", len(data)) + tag + data
        return c + struct.pack(">I", zlib.crc32(tag + data) & 0xFFFFFFFF)

    ihdr = struct.pack(">IIBBBBB", w, h, 8, 6, 0, 0, 0)
    return (b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", ihdr)
            + chunk(b"IDAT", zlib.compress(bytes(raw), 9)) + chunk(b"IEND", b""))


def write_png(path, size, master):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "wb") as f:
        f.write(png_bytes(downsample(master, size)))


def main():
    master = render_master()
    for density, size in [("mdpi", 48), ("hdpi", 72), ("xhdpi", 96),
                          ("xxhdpi", 144), ("xxxhdpi", 192)]:
        path = os.path.join(RES, "mipmap-" + density, "ic_launcher.png")
        write_png(path, size, master)
        print("wrote", path)
    splash = os.path.join(RES, "drawable-xxhdpi", "splash_logo.png")
    write_png(splash, 288, master)
    print("wrote", splash)


if __name__ == "__main__":
    main()
