#!/usr/bin/env python3
"""Write the all-zero counterpart of a configuration image: the same addresses, every word 0.

Usage: zero_image.py <neat_weights.hex> <out.hex>
Reads the $readmemh format in full (comments, "@address" tokens, any number of words per line, words without an address
following the previous one) and writes one "@address 00000000" line per word. The R² of a design loaded with the result
is information for the committee (RULES.md, section 8: the zero-image run).
"""
import argparse
import re
from pathlib import Path


def words_of(text):
    """The addresses of all data words of a $readmemh file."""
    text = re.sub(r"/\*.*?\*/", " ", text, flags=re.S)
    text = re.sub(r"//[^\n]*", " ", text)
    address, addresses = 0, []
    for token in text.split():
        if token.startswith("@"):
            address = int(token[1:], 16)
        else:
            addresses.append(address)
            address += 1
    return addresses


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("image", type=Path, help="the configuration image, rtl/gen/<session>/neat_weights.hex")
    ap.add_argument("out", type=Path, help="the all-zero image to write")
    a = ap.parse_args()
    src, dst = a.image, a.out
    addresses = words_of(src.read_text())
    lines = ["// all-zero image for the zero-image run"] + [f"@{address:04x} 00000000" for address in addresses]
    dst.write_text("\n".join(lines) + "\n")
    print(f"{dst}: {len(addresses)} words")


if __name__ == "__main__":
    main()
