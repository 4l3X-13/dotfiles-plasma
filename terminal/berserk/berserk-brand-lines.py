import math

W = 44
H = 42

# Gradiente vertical: rojo (#ff4d4d) -> naranja (#ff8c42) -> amarillo cálido (#ffd166)
stops = [
    (255, 72, 72),
    (255, 130, 55),
    (255, 205, 95),
]

def lerp(a, b, t):
    return int(round(a + (b - a) * t))

def color_for_row(y):
    pos = (y / max(1, H - 1)) * (len(stops) - 1)
    idx = min(int(pos), len(stops) - 2)
    t = pos - idx
    r = lerp(stops[idx][0], stops[idx + 1][0], t)
    g = lerp(stops[idx][1], stops[idx + 1][1], t)
    b = lerp(stops[idx][2], stops[idx + 1][2], t)
    return f"\033[38;2;{r};{g};{b}m"

# Construimos una máscara de la Marca del Sacrificio en rejilla (H x W)
cx = (W - 1) / 2.0
grid = [[" " for _ in range(W)] for _ in range(H)]

for y in range(H):
    # Eje central vertical (la "espada" / línea central)
    if 3 <= y <= H - 4:
        if abs(y - 16) > 1.2:
            for dx in (-1, 0, 1):
                col = int(round(cx + dx))
                if 0 <= col < W:
                    grid[y][col] = "┃"

    # Brazo superior izquierdo (sube hacia arriba-izquierda)
    for step in range(13):
        py = 14 - step * 0.95
        px = cx - 2.2 - step * 1.25
        if int(round(py)) == y and 1 <= int(round(px)) < W - 1:
            for k in range(-2, 3):
                if 0 <= int(round(px)) + k < W:
                    grid[y][int(round(px)) + k] = "━"

    # Brazo superior derecho (sube hacia arriba-derecha)
    for step in range(13):
        py = 14 - step * 0.95
        px = cx + 2.2 + step * 1.25
        if int(round(py)) == y and 1 <= int(round(px)) < W - 1:
            for k in range(-2, 3):
                if 0 <= int(round(px)) + k < W:
                    grid[y][int(round(px)) + k] = "━"

    # Brazos inferiores abiertos hacia abajo (izquierda y derecha)
    for step in range(15):
        py = 19 + step * 1.15
        px_l = cx - 2.5 - step * 1.15
        px_r = cx + 2.5 + step * 1.15
        if int(round(py)) == y:
            for px in (px_l, px_r):
                c0 = int(round(px))
                for k in range(-2, 3):
                    if 0 <= c0 + k < W:
                        grid[y][c0 + k] = "━"

# Convertimos filas con contenido a estilo de barras/líneas horizontales tipo escaneo
reset = "\033[0m"
for y in range(H):
    row_str = "".join(grid[y]).rstrip()
    if not row_str.strip():
        continue
    # Damos un aspecto de barras segmentadas horizontales en cada fila activa
    chars = []
    for x, ch in enumerate(row_str):
        if ch != " ":
            chars.append("━" if (x % 2 == 0) else "─")
        else:
            chars.append(" ")
    print(f"{color_for_row(y)}{''.join(chars)}{reset}")
