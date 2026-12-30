#!/usr/bin/env python3
import struct
import sys
from PIL import Image

# Default 2-color, 4-color, and 16-color Archimedes palettes (R, G, B)
DEFAULT_PALETTES = {
    1: [(0, 0, 0), (255, 255, 255)],
    2: [(0, 0, 0), (255, 0, 0), (255, 255, 0), (255, 255, 255)],
    4: [
        (0, 0, 0), (255, 0, 0), (0, 255, 0), (255, 255, 0),
        (0, 0, 255), (255, 0, 255), (0, 255, 255), (255, 255, 255),
        (0, 0, 0), (255, 0, 0), (0, 255, 0), (255, 255, 0),
        (0, 0, 255), (255, 0, 255), (0, 255, 255), (255, 255, 255),
    ],
}

# Standard RISC OS screen modes -> bits per pixel (bpp)
MODE_BPP = {
    0: 1, 1: 2, 2: 4, 4: 1, 5: 2, 8: 2, 9: 4, 10: 8,
    11: 2, 12: 4, 13: 8, 14: 4, 15: 8, 16: 4, 17: 8,
    18: 1, 19: 2, 20: 4, 21: 8, 25: 1, 26: 2, 27: 4, 28: 8
}

def convert_ff9(input_path, output_path):
    with open(input_path, "rb") as f:
        data = f.read()

    # Sprite area header (12 bytes on file; offset_first is relative to area start - 4)
    sprite_count, offset_first, _ = struct.unpack_from("<III", data, 0)
    if sprite_count < 1:
        raise ValueError("No sprites found in file.")

    sp = offset_first - 4  # Offset to first sprite header

    # Parse 44-byte RISC OS Sprite Control Block
    (next_off, name, width_words, height_minus_1,
     first_bit, last_bit, image_off, mask_off, mode) = struct.unpack_from("<I12sIIIIIII", data, sp)

    # Determine bits per pixel (supports both classic mode numbers and new-format mode words)
    if mode < 256:
        bpp = MODE_BPP.get(mode)
        if bpp is None:
            raise ValueError(f"Unsupported screen mode: {mode}")
    else:
        sprite_type = (mode >> 27) & 0xF
        bpp = {1: 1, 2: 2, 3: 4, 4: 8, 5: 16, 6: 32}[sprite_type]

    # width_words * 32 + last_bit + 1 - first_bit gives total used bits per row
    width_bits = (width_words * 32) + last_bit + 1 - first_bit
    width = width_bits // bpp
    height = height_minus_1 + 1

    row_bytes = (width_words + 1) * 4
    palette_bytes = image_off - 44

    # Extract RGB palette (RISC OS stores each entry as 8 bytes: 2 identical 0xBBGGRR00 words)
    palette = []
    if palette_bytes > 0:
        num_entries = palette_bytes // 8
        for i in range(num_entries):
            word = struct.unpack_from("<I", data, sp + 44 + i * 8)[0]
            r = (word >> 8) & 0xFF
            g = (word >> 16) & 0xFF
            b = (word >> 24) & 0xFF
            palette.append((r, g, b))
    elif bpp == 8:
        # Standard Archimedes 256-color VIDC fixed palette
        for i in range(256):
            r = (((i >> 4) & 1) | ((i >> 6) & 2) | ((i >> 1) & 4) | ((i >> 4) & 8)) * 17
            g = (((i >> 2) & 1) | ((i >> 4) & 2) | ((i >> 3) & 4) | ((i >> 3) & 8)) * 17
            b = ((i & 1) | ((i >> 3) & 2) | ((i >> 2) & 4) | ((i >> 2) & 8)) * 17
            palette.append((r, g, b))
    else:
        palette = DEFAULT_PALETTES[bpp]

    # Unpack little-endian pixels row by row
    img_start = sp + image_off
    pixels = []
    mask = (1 << bpp) - 1

    for y in range(height):
        row_offset = img_start + y * row_bytes
        row_data = data[row_offset : row_offset + row_bytes]
        for x in range(width):
            bit_pos = x * bpp + first_bit
            byte_val = row_data[bit_pos // 8]
            color_idx = (byte_val >> (bit_pos % 8)) & mask
            pixels.append(palette[color_idx % len(palette)])

    out_img = Image.new("RGB", (width, height))
    out_img.putdata(pixels)
    out_img.save(output_path)
    print(f"Converted {input_path} ({width}x{height}, {bpp}-bit, Mode {mode}) -> {output_path}")

if __name__ == "__main__":
    if len(sys.argv) != 3:
        print(f"Usage: {sys.argv[0]} <input,ff9> <output.bmp|output.png>")
        sys.exit(1)
    convert_ff9(sys.argv[1], sys.argv[2])

