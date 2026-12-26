
import argparse
import json
from pathlib import Path
from PIL import Image


def extract_sprites(
    image_path: str,
    sprite_size: int = 16,
    output: str = "output",
    atlas_id: int = 0
):
    image_path = Path(image_path)

    if not image_path.exists():
        raise FileNotFoundError(f"Image not found: {image_path}")

    spritesheet = Image.open(image_path).convert("RGBA")

    width, height = spritesheet.size

    output_dir = image_path.parent / output
    output_dir.mkdir(parents=True, exist_ok=True)

    sprites = []
    sprite_count = 0

    for y in range(0, height, sprite_size):
        for x in range(0, width, sprite_size):

            sprite = spritesheet.crop((
                x,
                y,
                x + sprite_size,
                y + sprite_size
            ))

            # Skip completely transparent sprites
            if sprite.getbbox() is None:
                continue

            atlas_x = x // sprite_size
            atlas_y = y // sprite_size

            filename = f"sprite_{atlas_y}_{atlas_x}.png"
            sprite_path = output_dir / filename

            sprite.save(sprite_path)

            sprites.append({
                "path": filename,
                "atlas_id": atlas_id,
                "atlas_coords": [atlas_x, atlas_y]
            })

            sprite_count += 1

    # Generate JSON index
    index = {
        "sprites": sprites
    }

    index_path = output_dir / "index.json"

    with open(index_path, "w", encoding="utf-8") as file:
        json.dump(index, file, indent=4)

    print(f"Extracted {sprite_count} sprites.")
    print(f"Output directory: {output_dir}")
    print(f"Index file: {index_path}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(
        description="Extract sprites from a spritesheet."
    )

    parser.add_argument("image", help="Path to the spritesheet image")

    parser.add_argument(
        "--size",
        type=int,
        default=16,
        help="Sprite dimensions (default: 16)"
    )

    parser.add_argument(
        "--output",
        type=str,
        default="output",
        help="Name of output directory"
    )

    parser.add_argument(
        "--atlas-id",
        type=int,
        required=True,
        help="Atlas identifier"
    )

    args = parser.parse_args()

    extract_sprites(
        args.image,
        args.size,
        args.output,
        args.atlas_id
    )
