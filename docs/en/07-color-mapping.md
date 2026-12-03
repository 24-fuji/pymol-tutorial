# 07. Representing Information with Color

Beyond the *shape* of a structure, you can show **numerical information** carried by atoms and residues as a color gradient on the structure.

The goal of this chapter is to be able to make figures like **Q7 (B-factor mapping) and Q8 (electrostatic potential)** of [Fig 3A of the reference paper](08-final-exercise.md).

For practice, we use hemoglobin (4hhb), which we used in chapter 03.

---

## Coloring with a gradient: `spectrum`

```
spectrum value-type, color-sequence, selection
```

This colors the atoms in the selection along the color sequence, from the minimum to the maximum of the chosen value.

### Example: rainbow from the N-terminus to the C-terminus

`count` is a number assigned in order (1, 2, 3, ...) to the atoms in the selection. If you select only α carbons (`name CA`), it becomes the residue order.

```
spectrum count, rainbow, polymer and name CA
```

The chain is colored as a rainbow from blue at the N-terminus to red at the C-terminus, so you can see how the chain is traced.

> The color of a ribbon (cartoon) is determined by the **color of each residue's α carbon**. When coloring a ribbon with a gradient, selecting only `name CA` is enough.

### Color sequences

| Syntax | Colors |
| --- | --- |
| `rainbow` | Blue → green → yellow → red |
| `blue_white_red` | Blue → white → red |
| `blue_red` | Blue → red |
| `red_white_blue` | Red → white → blue (the reverse of `blue_white_red`) |

---

## Representing B-factors with color

### What is a B-factor?

For each atom of an X-ray crystal structure, a number called the **B-factor (temperature factor)** is recorded along with the coordinates. The B-factor indicates **how much the position of that atom fluctuates (how poorly it is determined)** in the crystal.

| B-factor | Meaning | Typical location |
| --- | --- | --- |
| Small | The position is well determined | Inside the protein, middle of helices and sheets |
| Large | Fluctuating, position is uncertain | Surface loops, chain termini |

### Coloring with `spectrum b`

Specifying `b` as the value type colors by B-factor.

```
spectrum b, blue_white_red, polymer and name CA
```

Residues with small B-factors become blue and those with large B-factors red.

In the GUI, you can do the same with the object's **C** → `spectrum` → `b-factors(*/CA)`.

### Specifying the color range

`spectrum` automatically uses the minimum and maximum of the selection as the two ends. The range used is shown in the log.

```
 Spectrum: range ( 7.27000 to 76.16000).
```

If only a few atoms have extremely large values, most of the structure ends up the same color. In that case, specify the range with `minimum` and `maximum`. Values outside the range get the color at the corresponding end.

```
spectrum b, blue_white_red, polymer and name CA, minimum=10, maximum=40
```

> **Note for PyMOL 3.x**: When loading the mmCIF format, residues not visible in the crystal (residues without determined coordinates) are also loaded, for the sequence display, as atoms with **no coordinates and a B-factor of 0**. In 2a65, for example, the α carbons of residues 1–4, 133–134 and 516–519 are such atoms. Because of this, the automatic range may start from 0. Specify `minimum` / `maximum`, or exclude them by adding `and q > 0` (only atoms with occupancy greater than 0) to the selection.

### Selecting by value

Values such as the B-factor can also be used as selection conditions.

```
# Residues with a B-factor greater than 50
select high_b, polymer and name CA and b > 50
```

---

## Showing the surface: `surface`

```
show surface, polymer
```

This shows the molecular surface (the surface the solvent can touch). Use it to look at the shape of pockets and the properties of the surface.

| Task | Command |
| --- | --- |
| Make the surface semi-transparent | `set transparency, 0.5` (0 is opaque, 1 is transparent) |
| Remove the surface | `hide surface` |

### Remove unneeded molecules before making the surface

`remove` **deletes** the selected atoms from the structure (unlike `hide`, which only removes the display, this cannot be undone; reload the structure if needed).

```
# Delete water
remove solvent
# Delete the detergent
remove resn BOG
```

If water or detergent bound during crystallization remain, they get mixed into the surface and electrostatic potential calculations. Delete them before showing the surface.

### When you want to keep the original structure: `create`

Because `remove` deletes atoms from the original structure, it also affects other scenes that use the same structure (such as a scene showing the ions). When you want to keep the original structure as it is, use `create` to make **a copy of only the parts you need** as a new object, and use that instead.

```
# Copy only the protein part of 2a65 to make "leut_prot"
create leut_prot, 2a65 and polymer
```

The copy does not contain water or detergent, so there is no need to `remove` anything.

---

## Showing the electrostatic potential on the surface

You can show, by the color of the surface, where the protein surface is positively (plus) charged and where it is negatively (minus) charged.

### Making it in the GUI

The object's **A** → `generate` → `vacuum electrostatics` → `protein contact potential (local)`

### Making it with a command

```
util.protein_vacuum_esp("4hhb", mode=2)
```

This does the same thing as the GUI operation. Pass an **object name** as the argument (you cannot pass a selection such as `"4hhb and polymer"`). To calculate with the protein only, first delete unneeded molecules with `remove`, or make an object containing only the protein with `create` and pass that object's name.

When it runs, the surface is colored as follows.

| Color | Meaning |
| --- | --- |
| Blue | Positive potential (where there are many lysines, arginines, etc.) |
| White | Neutral |
| Red | Negative potential (where there are many aspartates, glutamates, etc.) |

The following objects are added to the object panel, separate from the original structure.

| Object | Content |
| --- | --- |
| `4hhb_e_chg` | A copy of the structure for the calculation. The **colored surface** is shown on this object |
| `4hhb_e_map` | The calculated potential data |
| `4hhb_e_pot` | A color bar showing the mapping between colors and values |

If you do not need the color bar, hide it with `disable 4hhb_e_pot` (the surface colors remain).

> When it runs, `WARNING: some unassigned atoms are being deleted` may be shown. This means atoms to which no charge could be assigned were removed from the calculation copy (`_e_chg`); the original structure is unchanged.

> This feature is a simplified calculation in vacuum and is only **a rough guide**. When you need an accurate electrostatic potential, for a paper for example, calculate it with dedicated software such as APBS.

---

## Review exercise: representing information with color

Using 4hhb, make the following two figures and save each as a scene.

This page shows **only the finished figures and the conditions**. Work out the steps yourself by looking back at the explanations in this chapter and chapter 04.

### Names used in this exercise

| Target | Residue name | Chain | Residue number |
| --- | --- | --- | --- |
| Hemoglobin (protein) | | A, B, C, D | |
| Heme | `HEM` | A, B, C, D | 142 (chains A, C) / 148 (chains B, D) |
| Phosphate ion | `PO4` | B, D | 147 |
| Water | `HOH` | | |

How to look up names, and the names in other structures, are summarized in [Appendix: List of Names and How to Look Them Up](appendix-names.md).

### Preparation

Create `ex07.pml` with the following content, and add your own commands after it.

```
reinitialize
fetch 4hhb
bg_color white
```

> Practice Q8 deletes atoms, so make practice Q7 first.

### Practice Q7: Representing B-factors with color

![Finished figure for practice Q7](../images/07-practice-q7.png)

- [ ] Show only the protein, as a ribbon (heme, phosphate ions and water are not shown)
- [ ] Color by B-factor with a blue → white → red gradient
- [ ] Set the color range from 10 (blue) to 40 (red)
- [ ] The whole protein fits on the screen
- [ ] Save as scene `Q7`

### Practice Q8: Showing the electrostatic potential

![Finished figure for practice Q8](../images/07-practice-q8.png)

- [ ] Remove water, heme and phosphate ions before calculating the electrostatic potential
- [ ] Show only the surface colored by electrostatic potential (no ribbons, etc.)
- [ ] Do not show the color bar
- [ ] The whole protein fits on the screen
- [ ] Save as scene `Q8`

<details>
<summary>Example answer (click to show)</summary>

This is just one possible answer. Other ways of writing it or other orientations are fine as long as the conditions are met.

An example of `ex07.pml`:

```
reinitialize
fetch 4hhb
bg_color white

# ===== Practice Q7: Representing B-factors with color =====
hide everything
show cartoon, polymer
spectrum b, blue_white_red, polymer and name CA, minimum=10, maximum=40
orient polymer
scene Q7, store

# ===== Practice Q8: Showing the electrostatic potential =====
hide everything
# Delete water
remove solvent
# Delete heme and phosphate ions
remove resn HEM+PO4
util.protein_vacuum_esp("4hhb", mode=2)
# Hide the color bar
disable 4hhb_e_pot
orient 4hhb_e_chg
scene Q8, store
```

</details>

### Checking

- The orientation and zoom do not have to match the finished figures exactly. If the conditions are met, you are done.
- In practice Q7, observe where in the structure the parts with large B-factors (red) are.
- What color is the surface of the central cavity surrounded by the four subunits? (Hint: a negatively charged molecule, 2,3-BPG, binds in this cavity.)
