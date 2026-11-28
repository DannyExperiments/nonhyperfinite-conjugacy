"""Render the selected lattice points through a horizontal shear using Pillow."""
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont


def frame(t):
    image = Image.new("RGB", (700, 358), "#f5f0e7")
    draw = ImageDraw.Draw(image)
    title = ImageFont.load_default(size=25)
    regular = ImageFont.load_default(size=18)
    ink, green, red = "#17363a", "#12655d", "#ae4b30"
    draw.text((26, 19), "The height slices under U(x,y) = (x+2y,y)", fill=ink, font=title)
    draw.line((25, 196, 674, 196), fill="#bdcdc8", width=2)
    for j, label, center, color in (
        (1, "Height 1: shifted coset", 131, red),
        (0, "Height 0: integer lattice", 267, green),
    ):
        draw.text((27, center-56), label, fill=color, font=regular)
        for a in range(-2, 3):
            for b in range(-1, 2):
                x, y = a+j/3, b+j/4
                cx, cy = 360+56*(x+2*t*y), center-34*y
                radius = 9 if a == b == 0 else 4
                draw.ellipse((cx-radius, cy-radius, cx+radius, cy+radius), fill=color)
    draw.text((27, 326), "Intermediate frames interpolate; the endpoint is the integral shear.", fill=ink, font=regular)
    return image


frames = [frame(k/12) for k in range(13)]
frames[0].save(
    Path(__file__).with_name("construction.gif"), save_all=True,
    append_images=frames[1:], duration=[900] + [65]*11 + [1300], loop=0,
)
