
g = open("input.txt").read().split()
h, w = len(g), len(g[0])

print(sum(
    g[r][c] == g[r][c+d] == g[r+d][c] == g[r+d][c+d] == "#"
    for r in range(h)
    for c in range(w)
    for d in range(1, min(h - r, w - c))
))
