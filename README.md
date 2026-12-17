# ASCII for ReShade

This ReShade effect turns single-player games into ASCII art. Each cell takes its color and brightness from the center of the cell. By default, the effect draws colored characters on black.

![ASCII shader running in Hollow Knight: Silksong](docs/media/silksong_ascii.png)

[Watch the full demo video (Persona 3 Reload intro)](https://youtu.be/IyDoVfipHFo)

**Tested in:** Hollow Knight: Silksong and Persona 3 Reload

## Tips

- Start with **Cell Size** set to 4, the value used in the demo video. Adjust it to fit your resolution.
- Cell size does not scale well across resolutions. The look changes a lot between 1080p, 1440p and ultrawide, so expect to tune it for your screen.
- I captured the screenshot and demo video at my own screen size and resolution, so other setups will look different.

## Installation

1. Install ReShade for your game.
2. Copy `Shaders/ASCII.fx` into the game's `reshade-shaders/Shaders/` folder.
3. Copy `Textures/ascii_atlas.png` into the game's `reshade-shaders/Textures/` folder.
4. Launch the game, open the ReShade overlay, and enable **ASCII**.

## Settings

| Setting | Range | Default | What it does |
| --- | --- | --- | --- |
| Cell Size | 4–32 px | 8 px | Sets the width and height of each cell. Smaller cells show more detail. |
| Color | On / Off | On | Tints glyphs with the sampled color. Turn it off for white glyphs. |
| Contrast | 0.2–1.5 | 0.6 | Adjusts brightness before glyph selection. Values below 1 lift midtones, while values above 1 darken them. |
| Max Glyph | 1–9 | 8 | Sets the highest glyph index, counting from 0. Set it to 9 to use all ten glyphs. |
| Invert | On / Off | Off | Inverts the sampled color before glyph selection, so dark areas get denser glyphs. With Color on, it also inverts their tint. |
| Brightness | 0–3 | 1 | Multiplies the intensity of all glyphs without changing glyph selection. |
| Background Opacity | 0–1 | 1 | Controls the black backdrop. At 0 the original game shows through between glyphs. At 1 the gaps are black. |

## Screenshots

| Before | After |
| --- | --- |
| Original game screenshot coming soon | ASCII screenshot coming soon |

## Credits

The ASCII effect was inspired by Acerola's video [I Tried Turning Games Into Text](https://www.youtube.com/watch?v=gg40RWiaHRY).
