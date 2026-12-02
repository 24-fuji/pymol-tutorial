# 11. Making Movies

A protein's 3D structure is sometimes hard to convey with a single still image. In presentation slides, movies of a structure slowly rotating, or of the view moving from the whole structure into a binding site, are often used. This chapter covers how to make movies in PyMOL and export them as MP4 or GIF.

> Reference: "Movies" in [PyMOL Wiki - Practical Pymol for Beginners](https://wiki.pymol.org/index.php/Practical_Pymol_for_Beginners)

---

## Preparation: ffmpeg

To export MP4 from PyMOL, you need the video conversion software **ffmpeg**. Check whether it is installed.

```bash
ffmpeg -version
```

If `command not found` is shown, install it.

```bash
sudo apt install ffmpeg
```

---

## How movies work: frames

A PyMOL movie is a sequence of **frames** (the individual pages of a flip book). You decide the view for each frame, and they are drawn in order.

| Term | Meaning |
| --- | --- |
| Number of frames | The length of the movie. At 30 frames per second, 120 frames is 4 seconds |
| `mset 1 x120` | Prepare a 120-frame movie |
| `mplay` / `mstop` | Play / stop the movie (same as the ▶ / ■ buttons below the viewer) |
| `mclear` | Clear the movie settings |

---

## Rotating movies

### Making one with commands

```
# 120 frames (4 seconds at 30 fps)
mset 1 x120
# One full rotation around the y axis (the screen's vertical axis) over frames 1–120
movie.roll 1, 120, 1, y
# Play to check
mplay
```

If you set "loop" in `movie.roll start, end, loop, axis` to `1`, the last frame connects to the first, so there is no break when it plays repeatedly.

![Frames of a rotating movie](../images/11-roll-frames.png)

### Rocking

To swing back and forth by a fixed angle instead of making a full rotation, use `movie.rock`.

```
mset 1 x120
# Swing back and forth over a 30° range
movie.rock 1, 120, 30, 0, 1, y
```

### Making one in the GUI

Choose from `Movie` → `Program` → `Camera Loop` in the menu.

| Menu | Motion |
| --- | --- |
| `Y-Roll` → `4 seconds`, etc. | One full rotation around the y axis |
| `Y-Rock` → `30 deg. over 4 sec.`, etc. | Swinging back and forth around the y axis |
| `X-Roll` / `X-Rock` | Around the x axis (the screen's horizontal axis) |
| `Nutate` | Nutation (rotating while slightly tilted) |

---

## Movies that move from scene to scene

If you assign the **scenes** covered in chapter 04 to chosen frames, the views in between are connected smoothly and automatically. You can make, for example, a movie that moves in from the overall view to the binding site.

```
# Prepare two scenes
orient polymer
scene overview, store
zoom organic, 4
scene closeup, store

# Assign the scenes to a 90-frame movie
mset 1 x90
# Frame 1 is the overall view
mview store, 1, scene=overview
# Move in to the binding site at frame 45
mview store, 45, scene=closeup
# Return to the overall view at frame 90
mview store, 90, scene=overview
mplay
```

![Frames of a movie connecting scenes](../images/11-scene-frames.png)

---

## Exporting

### Exporting to MP4: `movie.produce`

```
# Ray trace and export each frame
set ray_trace_frames, 1
movie.produce movie.mp4, quality=90
```

In the GUI, you can do the same with `File` → `Export Movie As` → `MPEG...` in the menu.

> When `ray_trace_frames` is `0` (the default), frames are exported as drawn on screen. This is fast, but there are no shadows etc. Ray tracing takes time for every frame, and 120 frames can take several minutes.

> The movie size is determined by the size of the viewer. Set the size first with something like `viewport 1280, 720` before exporting.

### Exporting to numbered PNGs: `mpng`

```
set ray_trace_frames, 1
mpng frames/frame, width=1280, height=720
```

A PNG is saved for each frame, as `frames/frame0001.png`, `frames/frame0002.png`, and so on.

The output directory `frames` must be created first (otherwise you get `MoviePNG-Error: unable to write`). Run `mkdir frames` in the terminal, or create it in the script like this:

```
python
import os
os.makedirs("frames", exist_ok=True)
python end
```

In the GUI, it is `File` → `Export Movie As` → `PNG Images...`.

Numbered PNGs can be converted to a movie or GIF with ffmpeg.

```bash
# MP4 (30 fps)
ffmpeg -framerate 30 -i frames/frame%04d.png -c:v libx264 -pix_fmt yuv420p movie.mp4

# GIF (15 fps, 480 pixels wide)
ffmpeg -framerate 15 -i frames/frame%04d.png \
  -vf "fps=15,scale=480:-1:flags=lanczos,split[a][b];[a]palettegen[p];[b][p]paletteuse" \
  -loop 0 movie.gif
```

| Format | Suitable for |
| --- | --- |
| MP4 | Embedding in slides (PowerPoint, etc.), keeping the file small |
| GIF | Pasting into web pages or chats, automatic looping playback regardless of software |

> `-pix_fmt yuv420p` makes the video a format that many video players and PowerPoint can play.

---

## Review exercise: making a rotating movie

Make a movie of LeuT (2a65) rotating.

This page shows **only the finished sample and the conditions**.

### Names used in this exercise

| Target | Residue name | Chain | Residue number |
| --- | --- | --- | --- |
| LeuT (protein) | | A | 1–519 |
| Sodium ions (Na⁺) | `NA` | A | 751, 752 |
| Substrate leucine | `LEU` | A | 601 |
| Molecules not shown | `CL` (Cl⁻), `BOG` (detergent), `HOH` (water) | A | |

How to look up names, and the names in other structures, are summarized in [Appendix: List of Names and How to Look Them Up](appendix-names.md).

### Finished sample

![Finished sample for the review exercise](../images/11-goal.gif)

### Conditions

- [ ] The protein is a pale green (`palegreen`) ribbon
- [ ] Show the 2 Na⁺ ions as purple spheres and the substrate leucine as sticks (carbon yellow)
- [ ] The background is white (opaque)
- [ ] One full rotation around the y axis. When played repeatedly, it does not stop or jump at the seam
- [ ] Export `leut_roll.mp4`, 4 seconds (120 frames) at 30 fps
- [ ] Also export the same movie as `leut_roll.gif`, 480 pixels wide or less
- [ ] Put the whole sequence of operations into `ex11.pml`

<details>
<summary>Example answer (click to show)</summary>

This is just one possible answer. Other ways of writing it or other orientations are fine as long as the conditions are met.

An example of `ex11.pml`. Running it with `pymol -cq ex11.pml` takes several minutes.

```
reinitialize
fetch 2a65
bg_color white
set ray_opaque_background, 1

# Display
hide everything
show cartoon, polymer
color palegreen, polymer
show spheres, resn NA
color purple, resn NA
show sticks, resn LEU and not polymer
util.cbay resn LEU and not polymer
orient polymer

# Movie size (becomes the size of the MP4)
viewport 640, 640
zoom polymer, 2

# One full rotation around the y axis over 120 frames (4 seconds at 30 fps). Loop = 1 removes the seam
mset 1 x120
movie.roll 1, 120, 1, y

# Ray trace each frame and export the MP4
set ray_trace_frames, 1
movie.produce leut_roll.mp4, quality=90

# Also export numbered PNGs for the GIF (create the output directory first)
python
import os
os.makedirs("frames", exist_ok=True)
python end
mpng frames/frame, width=480, height=480
```

Make the GIF from the exported numbered PNGs in the terminal. They are read at 30 fps and thinned to 15 fps, so the GIF is also 4 seconds long, like the MP4.

```bash
ffmpeg -framerate 30 -i frames/frame%04d.png \
  -vf "fps=15,scale=480:-1:flags=lanczos,split[a][b];[a]palettegen[p];[b][p]paletteuse" \
  -loop 0 leut_roll.gif
```

</details>

### Checking

- Play the MP4 in a video player and check that it is 4 seconds long.
- If you have time, also try making a movie that moves in from the overall view to the Na⁺ binding site and back.
