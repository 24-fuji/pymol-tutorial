# 04. Commands and Scripts Basics

In chapters 02 and 03 we mainly used the GUI. From this chapter on, we mainly use commands.

In the GUI you have to redo the same operations with the mouse every time, and you cannot specify fine-grained ranges. With commands you can:

- Make fine-grained specifications such as "only residues 100–200 of chain A"
- Save operations to a file (a script) and remake the same figure as many times as you like
- Use features that are not in the GUI menus (such as the analysis features used from chapter 05 on)

The goal of this chapter is to be able to make figures like **Q1 (overall structure), Q2 (showing ions) and Q3 (showing residues)** of [Fig 3A of the reference paper](08-final-exercise.md) with a script.

As the subject, we use the amino acid transporter **LeuT (PDB ID: 2a65)**, the same as in the paper. Besides the protein (chain A), 2a65 contains the following molecules.

| Residue name | Content |
| --- | --- |
| `LEU` 601 | The substrate leucine (a separate molecule from the leucines in the protein) |
| `NA` 751, 752 | Sodium ions (Na⁺) |
| `CL` 753 | Chloride ion (Cl⁻) |
| `BOG` | Detergent used for crystallization |
| `HOH` | Water molecules |

---

## Using the command line

Type a command on the PyMOL command line and press Enter to run it (for where the command line is, see [Window layout in chapter 02](02-basic-operations.md#window-layout)).

```
fetch 2a65
```

| Action | Effect |
| --- | --- |
| `↑` / `↓` keys | Recall previously entered commands |
| `Tab` key | Complete command names and object names |
| `help command-name` | Show the description of a command (e.g. `help show`) |

### How commands are written

Many commands have the form "`command-name argument1, argument2`". The second argument is in most cases **which atoms to act on (a selection)**.

```
# Show "atoms with residue name LEU" as sticks
show sticks, resn LEU
# Make "chain A" red
color red, chain A
```

If you omit the selection, all atoms (`all`) are targeted.

---

## Writing and running scripts

A text file containing a list of commands is called a **script**. Files containing PyMOL commands use the extension `.pml`.

```
# leut.pml
# Lines starting with "#" are comments (they are not executed)
reinitialize
fetch 2a65
hide everything
show cartoon
bg_color white
```

> **Caution**: In PyMOL commands, a comment is only valid when `#` is written at the **beginning of a line**. If you write it after a command, as in `bg_color white  # make the background white`, everything after `#` is read as part of the command, causing errors such as `unknown color`. Write comments on the line above the command.

Run a script in one of the following ways.

```bash
# From the terminal (PyMOL starts and runs the script)
pymol leut.pml
```

```
# From the PyMOL command line ("@" followed by the file name)
@leut.pml
```

> When you give a file name on the PyMOL command line, it is a relative path from PyMOL's **working directory**. Check the current working directory with `pwd`, and change it with `cd` (e.g. `cd ~/pymol-work`).

### Start with `reinitialize`

We recommend writing `reinitialize` on the first line of a script. `reinitialize` removes all loaded molecules and settings and returns PyMOL to the state right after startup.

This way, no matter how many times you run the script, you get **the same result every time**, unaffected by earlier operations.

---

## Selection syntax

Many PyMOL operations are done by specifying "which atoms". You specify them using properties (attributes) of the atoms, as follows.

### Frequently used attributes

| Syntax | Meaning | Example |
| --- | --- | --- |
| `chain` | Chain | `chain A` |
| `resi` | Residue number | `resi 108`, `resi 100-200`, `resi 108+253+256` |
| `resn` | Residue name | `resn LEU`, `resn NA+CL` |
| `name` | Atom name | `name CA` (α carbon), `name N+C+O` (backbone atoms) |
| `elem` | Element | `elem C`, `elem O` |
| `ss` | Secondary structure | `ss h` (helix), `ss s` (sheet), `ss l+''` (loop) |

Joining with `+` means "any of these", and joining with `-` means "a range".

### Selecting by type of molecule

| Syntax | Meaning | In 2a65 |
| --- | --- | --- |
| `polymer` | Proteins and nucleic acids | LeuT itself |
| `organic` | Organic molecules other than proteins and nucleic acids | The substrate leucine, the detergent (BOG) |
| `inorganic` | Inorganic substances | Na⁺ and Cl⁻ |
| `metals` | Metals | Na⁺ |
| `solvent` | Water | HOH |

### Combining: `and` / `or` / `not`

| Syntax | Meaning |
| --- | --- |
| `A and B` | Both A and B |
| `A or B` | A or B |
| `not A` | Everything except A |
| `( )` | Groups a part to be evaluated first |

```
# Residues 1–100 of the protein
polymer and resi 1-100
# Na⁺ and Cl⁻ (same as resn NA+CL)
resn NA or resn CL
# Things that are neither protein nor water
not polymer and not solvent
# The substrate leucine (excluding Leu in the protein)
resn LEU and not polymer
# Only the side chain of residue 108
polymer and resi 108 and not name N+C+O
```

> `resn LEU` alone also selects all 61 leucine residues in the protein. To select only the substrate leucine, add `not polymer`.

---

## Naming a selection: `select`

When you use the same selection many times, give it a name with `select`.

```
select ions, resn NA+CL
select substrate, resn LEU and not polymer
```

A named selection appears in the object panel as `(ions)`, for example, and from then on you can refer to it by name alone.

```
show spheres, ions
color yellow, substrate
```

Selected atoms are highlighted with pink dots in the viewer. Use `deselect` to remove the highlighting (the selection itself remains).

```
deselect
```

> The `(sele)` created when you click atoms in the viewer is the same kind of selection. You can use it in commands as `sele`.

---

## Changing representations: `show` / `hide` / `show_as`

| Command | Effect |
| --- | --- |
| `show representation, selection` | **Adds** the given representation |
| `hide representation, selection` | **Removes** the given representation (`hide everything` removes all) |
| `show_as representation, selection` | Removes the current representations and shows **only** the given one |

```
# Remove everything
hide everything
# Protein as ribbon
show cartoon, polymer
# Ions as spheres
show spheres, ions
# Substrate as sticks
show sticks, substrate
```

For the main representations, see [the table in chapter 02](02-basic-operations.md#main-representations).

---

## Changing colors: `color` / `bg_color`

```
# Make the protein green
color green, polymer
# Make Na⁺ purple
color purple, resn NA
# Make the background white
bg_color white
```

You can use color names such as `red`, `green`, `blue`, `yellow`, `orange`, `purple` and `grey70` (the larger the number, the lighter the grey). You can see the available color names in the menu of the GUI's **C** button.

### Coloring by element

Residues shown as sticks are easier to see when colored by element. `util.cb○○` are commands that make "carbon ○○, and other elements (N blue, O red, etc.) their element colors".

| Command | Carbon color |
| --- | --- |
| `util.cbag selection` | Green |
| `util.cbay selection` | Yellow |
| `util.cbac selection` | Cyan |
| `util.cbaw selection` | White |
| `util.cnc selection` | Color only non-carbon atoms by element (carbon keeps its current color) |
| `util.cbc selection` | Give each chain a different color |

```
util.cbay substrate
```

---

## Setting the view

| Command | Effect |
| --- | --- |
| `orient selection` | Rotates so the selection is easy to see and fits it on the screen |
| `zoom selection, margin` | Zooms so the selection fits on the screen. The margin is in Å (e.g. `zoom ions, 8`) |
| `center selection` | Moves the selection to the center of the screen (does not change the zoom) |
| `turn axis, angle` | Rotates around a screen axis (`x`, `y`, `z`) (e.g. `turn y, 90`) |
| `clip slab, thickness` | Shows only a slab of the given thickness (Å) in front of and behind the screen center. Use it when structures in front get in the way |

### Keeping a view set with the mouse in a script: `get_view`

When you want a script to reproduce a view you adjusted with the mouse, run `get_view`. Output like the following appears in the log.

```
### cut below here and paste into script ###
set_view (\
     0.271275580,    0.901609838,   -0.336911619,\
    ...
    96.335266113,  148.044067383,  -20.000000000 )
### cut above here and paste into script ###
```

Copy everything from `set_view (` to `)` and paste it into your script, and the same view is reproduced when the script runs.

---

## Saving scenes: `scene`

A **scene** is a named snapshot of the "representations, colors and view" at that moment. You can store multiple figures in one session and switch between them by name.

```
# Save the current state as "Q1"
scene Q1, store
# Recall "Q1"
scene Q1
# List the saved scenes
scene *
```

In the GUI, you can save and recall scenes from `Scene` in the menu. You can also step through scenes with the buttons below the viewer or the `Page Up` / `Page Down` keys.

Scenes are saved together in the session file (`.pse`). In the final exercise ([chapter 08](08-final-exercise.md)), you make 8 scenes, Q1–Q8, with a single script.

> After finishing one scene, tidy up the display with `hide everything` or similar before making the next scene, so that the previous scene's display does not get mixed in.

---

## Review exercise: making display figures

Using 2a65, make the following three figures and save each as a scene.

This page shows **only the finished figures and the conditions**. Work out the steps yourself by looking back at the explanations in this chapter.

### Names used in this exercise

| Target | Residue name | Chain | Residue number | Atom name |
| --- | --- | --- | --- | --- |
| LeuT (protein) | | A | 1–519 | |
| Chloride ion (Cl⁻) | `CL` | A | 753 | |
| Substrate leucine | `LEU` | A | 601 | |
| Residues surrounding the substrate | `TYR`, `PHE`, `SER` | A | 108, 253, 256 | |
| Backbone atoms (excluded when showing only side chains) | | | | `N`, `C`, `O` |
| Not shown | `HOH` (water), `BOG` (detergent), `NA` (Na⁺) | | | |

> The protein also contains 61 leucines with residue name `LEU`. To see how to select only the substrate leucine, look back at "Selection syntax" in this chapter.

How to look up names, and the names in other structures, are summarized in [Appendix: List of Names and How to Look Them Up](appendix-names.md).

### Preparation

Create `ex04.pml` with the following content, and add your own commands after it.

```
reinitialize
fetch 2a65
bg_color white
```

Finally, check that the three scenes are correctly reproduced **even when you rerun the script from the beginning** with `@ex04.pml`.

### Practice Q1: Overall structure

![Finished figure for practice Q1](../images/04-practice-q1.png)

- [ ] Show only the protein, as a ribbon (water, ions, substrate and detergent are not shown)
- [ ] Color residues 1–260 light blue (`lightblue`) and residues 261–519 salmon pink (`salmon`)
- [ ] The whole protein fits on the screen
- [ ] Save as scene `Q1`

### Practice Q2: Showing ions

![Finished figure for practice Q2](../images/04-practice-q2.png)

- [ ] The protein is a green ribbon
- [ ] Show Cl⁻ (`CL` 753) as an orange (`orange`) sphere
- [ ] Cl⁻ is at the center of the screen, zoomed in enough that the surrounding helices are visible
- [ ] Cl⁻ is not hidden by ribbons in front
- [ ] Save as scene `Q2`

### Practice Q3: Showing residues

![Finished figure for practice Q3](../images/04-practice-q3.png)

- [ ] The protein is a pale green (`palegreen`) ribbon
- [ ] Show the substrate leucine (`LEU` 601) as sticks, with carbon yellow (do not show the leucines in the protein as sticks)
- [ ] Show the **side chains** of the 3 residues surrounding the substrate, TYR-108, PHE-253 and SER-256, as sticks, with carbon green
- [ ] The substrate and the 3 residues appear large in the center of the screen and are not hidden by ribbons in front
- [ ] Save as scene `Q3`

<details>
<summary>Example answer (click to show)</summary>

This is just one possible answer. Other ways of writing it or other orientations are fine as long as the conditions are met.

An example of `ex04.pml`:

```
reinitialize
fetch 2a65
bg_color white

# ===== Practice Q1: Overall structure =====
hide everything
show cartoon, polymer
color lightblue, polymer and resi 1-260
color salmon, polymer and resi 261-519
orient polymer
scene Q1, store

# ===== Practice Q2: Showing ions =====
hide everything
show cartoon, polymer
color green, polymer
show spheres, resn CL
color orange, resn CL
orient resn CL
zoom resn CL, 8
# Clip away the ribbons in front so that Cl⁻ is visible
clip slab, 14
scene Q2, store

# ===== Practice Q3: Showing residues =====
hide everything
select substrate, resn LEU and not polymer
select pocket, polymer and resi 108+253+256
show cartoon, polymer
color palegreen, polymer
show sticks, substrate
util.cbay substrate
# Side chains only (excluding backbone N, C, O)
show sticks, pocket and not name N+C+O
util.cbag pocket
orient pocket or substrate
zoom pocket or substrate, 1
clip slab, 10
deselect
scene Q3, store
```

</details>

### Checking

- The orientation and zoom do not have to match the finished figures exactly. If the conditions are met, you are done.
- Check that you can switch between the three figures with `scene Q1`, `scene Q2` and `scene Q3`.
