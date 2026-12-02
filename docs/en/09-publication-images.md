# 09. Making Figures for Papers and Slides

This is where the practical part begins. Up to chapter 08 we covered *what to show*. This chapter covers the settings for exporting your figures at **a quality you can put in papers and slides**.

> Reference: "Saving an image" in [PyMOL Wiki - Practical Pymol for Beginners](https://wiki.pymol.org/index.php/Practical_Pymol_for_Beginners). This chapter expands on it for PyMOL 3.1.

---

## Image size and resolution

### Specifying the size with `png`

```
png figure.png, width=2400, height=1800, dpi=300, ray=1
```

| Argument | Meaning |
| --- | --- |
| `width`, `height` | Image size (pixels). If you specify only one, the other is determined by the screen's aspect ratio |
| `dpi` | The resolution recorded in the image. It determines the printed size |
| `ray=1` | Ray trace before saving |

**Print size (inches) = number of pixels ÷ dpi**. For example, `width=2400, dpi=300` gives a width of 8 inches (about 20 cm).

| Use | Guideline |
| --- | --- |
| Paper figure (single column, about 8.5 cm) | Width 1000–1200 pixels or more, 300 dpi |
| Paper figure (double column, about 17 cm) | Width 2000–2400 pixels or more, 300 dpi |
| Slide (full screen) | Width about 1920 pixels |

> The required resolution differs from journal to journal. Always check the submission guidelines.

### Matching the screen's aspect ratio: `viewport`

If you specify both `width` and `height` in `png` and their aspect ratio differs from the screen's, more (or less) is captured at the top/bottom or left/right than on the screen. If you set the screen to the same aspect ratio as the image you save, exactly what you see is saved.

```
# Make the viewer 800 × 600 (4:3)
viewport 800, 600
```

### Ray and `draw`

| Method | Characteristics |
| --- | --- |
| `ray=1` (or the `ray` command) | High-quality image with computed shadows and highlights. Takes time |
| `draw width, height` | Renders the screen drawing (OpenGL) at high resolution as is. Fast, but no shadows etc. (only when launched with the GUI) |

Use Ray as the default. A ray-traced image returns to the normal display if you move the molecule even slightly, so it is safest to ray trace at the same time as saving, as in `png ..., ray=1`.

### Improving on-screen display quality

The quality of the GUI display (when not ray traced) can be changed with `Display` → `Quality` in the menu. `Maximum Quality` makes ribbons and spheres on screen smoother.

```
# Reduce jagged edges in ray-traced images (default 1)
set antialias, 2
```

---

## Background

```
# Make the background white
bg_color white
# Make the background opaque
set ray_opaque_background, 1
# Make the background transparent
set ray_opaque_background, 0
```

A PNG with a **transparent** background is handy for colored slide backgrounds or for overlaying on other figures.

> **Caution**: The default value of `ray_opaque_background` is `-1` ("follow the screen setting"). When launched with the GUI it is opaque, but when you run a script with `pymol -c` (no GUI) **the background may become transparent**. When you want a white background, writing `set ray_opaque_background, 1` in the script makes sure of it.

---

## Changing the ray tracing style: `ray_trace_mode`

Changing `ray_trace_mode` gives a style with outlines.

![Comparison of ray_trace_mode](../images/09-ray-modes.png)

```
set ray_trace_mode, 1
```

| Value | Style |
| --- | --- |
| `0` | Normal (default) |
| `1` | Normal colors plus black outlines |
| `2` | Black-and-white line drawing |
| `3` | Illustration style with fewer colors + outlines |

The color and thickness of the outlines can be changed with the following settings.

```
# Outline color
set ray_trace_color, grey30
# Adjust outline thickness (the larger, the more and thicker the lines)
set ray_trace_gain, 0.5
```

> Outline thickness is determined relative to the number of pixels in the image. When you export a large image, the lines look relatively thin.

---

## Settings for polishing the appearance

| Setting | Effect |
| --- | --- |
| `set ray_shadow, 0` | Remove shadows when ray tracing |
| `set specular, 0` | Remove highlights for a matte look |
| `set depth_cue, 0` / `set ray_trace_fog, 0` | Remove the effect (fog) that makes distant parts look whitish and hazy |
| `set cartoon_fancy_helices, 1` | Give helices a 3D cross-section with rounded edges |
| `set cartoon_transparency, 0.5` | Make ribbons semi-transparent (0–1) |
| `set transparency, 0.3` | Make surfaces semi-transparent (0–1) |
| `set cartoon_side_chain_helper, 1` | When ribbons and sticks are shown together, hide the backbone atoms and show only the side chains as sticks |
| `set stick_radius, 0.2` | Stick thickness (default 0.25) |
| `set sphere_scale, 0.5` | Sphere size scale factor |

If you add a selection or object name at the end, a setting applies only to that part.

```
# Make only the ribbon of 2qju semi-transparent
set cartoon_transparency, 0.6, 2qju
```

---

## Using presets

From an object's **A** → `preset`, you can apply a frequently used combination of representations at once. This is convenient as a starting point when you begin making a figure.

![Comparison of presets](../images/09-presets.png)

| Preset | Content |
| --- | --- |
| `simple` | Backbone as lines, small molecules as sticks |
| `ball and stick` | All atoms as balls and sticks |
| `pretty` | Rainbow ribbon, small molecules as sticks |
| `publication` | `pretty` with a more publication-oriented look (helix shape, etc.) |
| `ligand sites` | Shows the residues around small molecules and the surface of the binding pocket |
| `b factor putty` | A tube that is thicker and redder where the B-factor is larger |

As commands, write e.g. `preset.publication("1hsg")` (`preset.simple`, `preset.ball_and_stick`, `preset.pretty`, `preset.ligand_sites`, `preset.b_factor_putty`).

> Presets change not only the representations but also colors and settings. We recommend applying a preset first and then adjusting colors and so on yourself.

---

## Polishing labels

```
# "ASP25"
label polymer and resi 25 and name CA, "%s%s" % (resn, resi)
# "D25" (one-letter code)
label polymer and resi 25 and name CA, "%s%s" % (oneletter, resi)
# "Asp25 (A)"
label polymer and resi 25 and name CA, "Asp%s (%s)" % (resi, chain)
```

The values of the attributes listed after `%` are inserted into the `%s` placeholders in order. Frequently used attributes are `resn` (residue name), `resi` (residue number), `chain` (chain), `oneletter` (one-letter residue code) and `name` (atom name).

| Setting | Effect |
| --- | --- |
| `set label_size, 18` | Text size. When you export a larger image, the text gets larger accordingly |
| `set label_color, black` | Text color |
| `set label_position, (x, y, z)` | Offset from the atom (Å). Increasing `z` brings the label toward the camera, so it is less likely to be hidden by other structures |
| `set float_labels, on` | Always show labels in front on screen |
| `set label_font_id, 7` | Font (choose from 5–16, etc.; 7 is bold) |
| `hide labels` | Remove labels |

`label_position` can also be applied to only some labels by adding a selection.

```
set label_position, (-4, 2, 15), chain A and resi 25
set label_position, (4, 2, 15), chain B and resi 25
```

> When ray tracing, labels are also placed and drawn in 3D space. As a result, labels visible on screen may be hidden by ribbons in the ray-traced image. If they are hidden, increase the `z` of `label_position` to bring them forward.

---

## Review exercise: making a figure for a paper

Make a figure for a paper of the complex of HIV-1 protease and an inhibitor (1hsg, used in chapter 02).

This page shows **only the finished figure and the conditions**. Work out the steps yourself by looking back at this chapter.

### Preparation

```
reinitialize
fetch 1hsg
```

### Names used in this exercise

| Target | Residue name | Chain | Residue number | Atom name |
| --- | --- | --- | --- | --- |
| HIV-1 protease | | A, B | 1–99 | |
| The inhibitor indinavir | `MK1` | B | 902 | |
| Catalytic residue | `ASP` | Both A and B | 25 | Any atom for the label (e.g. `CG`) |
| Backbone atoms | | | | `N`, `C`, `O` |
| Water | `HOH` | | | |

How to look up names, and the names in other structures, are summarized in [Appendix: List of Names and How to Look Them Up](appendix-names.md).

### Finished figure

![Finished figure for the review exercise](../images/09-goal.png)

### Conditions

- [ ] The protein is a ribbon, with chain A light blue (`lightblue`) and chain B pink (`lightpink`)
- [ ] Show the inhibitor (`MK1`) as sticks, with carbon yellow
- [ ] Show the side chains of the catalytic residue Asp25 of both chains as sticks, with carbon green
- [ ] Label Asp25 with "Asp25 (A)" and "Asp25 (B)" in black text, readable and not hidden by the ribbon
- [ ] Use the outlined style (`ray_trace_mode 1`)
- [ ] Water is not shown
- [ ] Save `1hsg_figure.png`, 2400 pixels wide × 1800 pixels high at 300 dpi, with a white **opaque** background
- [ ] Save the same figure with a **transparent background** as `1hsg_figure_transparent.png`
- [ ] Put the whole sequence of operations into `ex09.pml`; running it with `pymol -cq ex09.pml` (no GUI) produces the same two images

<details>
<summary>Example answer (click to show)</summary>

This is just one possible answer. Other ways of writing it or other orientations are fine as long as the conditions are met.

An example of `ex09.pml`:

```
reinitialize
fetch 1hsg
bg_color white
set ray_opaque_background, 1

# Display: ribbon (color per chain) + inhibitor + Asp25
hide everything
show cartoon, polymer
color lightblue, chain A and polymer
color lightpink, chain B and polymer
show sticks, resn MK1
util.cbay resn MK1
select asp25, polymer and resn ASP and resi 25
show sticks, asp25 and not name N+C+O
util.cbag asp25

# Labels: shift chain A to the left and chain B to the right, and increase z to bring them forward
label asp25 and name CG, "Asp%s (%s)" % (resi, chain)
set label_size, 18
set label_color, black
set label_position, (-4, 2, 15), asp25 and chain A
set label_position, (4, 2, 15), asp25 and chain B

# Outlined style
set ray_trace_mode, 1

orient polymer
zoom polymer, -4
deselect

# Save with an opaque background
png 1hsg_figure.png, width=2400, height=1800, dpi=300, ray=1
# Save with a transparent background
set ray_opaque_background, 0
png 1hsg_figure_transparent.png, width=2400, height=1800, dpi=300, ray=1
```

</details>

### Checking

- The orientation and zoom do not have to match the finished figure exactly. If the conditions are met, you are done.
- Open the saved images in an image viewer and check the size and the background (whether it is transparent).
