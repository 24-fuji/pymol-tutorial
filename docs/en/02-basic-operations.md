# 02. Basic Operations

This chapter covers the PyMOL window layout, mouse controls, loading structures and switching representations, and saving images and sessions.

For installation and launching, see [01. Installation and Launching](01-install.md). The explanations here use the window of PyMOL 3.1 (conda edition).

> Reference: [Ouchi de Kaiseki - PyMOL basic operations](https://ouchidekaiseki.com/operation.php) (in Japanese)
> The reference site describes an older version, in which the menu window and the 3D display window are separate. Since PyMOL 2.x these two are combined into a single window, but the buttons and menus do the same things.

## Window layout

When you launch `pymol`, a single window opens. The image below shows the state after loading a structure with `fetch 1hsg`.

![PyMOL window layout](../images/02-gui-overview.png)

| No. | Part | Role |
| --- | --- | --- |
| 1 | Menu bar | Reading and writing files, display settings, background color, etc. |
| 2 | Log | Shows the commands you ran and their results |
| 3 | Command line | Type PyMOL commands here |
| 4 | Buttons | Frequently used operations: `Reset` (reset the view), `Zoom` (zoom so everything fits), `Orient` (turn the molecule to a good viewing angle), `Draw/Ray` (make a high-quality image), etc. |
| 5 | Viewer | 3D display of the molecules. Rotate, zoom and move with the mouse |
| 6 | Object panel | List of loaded molecules (objects) and selections. Click a name to toggle it on and off |
| 7 | Mouse controls quick reference | The current mouse assignments (see below) |
| 8 | Command line (viewer side) | You can type commands here as in 3. After you click the viewer, input goes here |

### The A / S / H / L / C buttons in the object panel

Each object and selection has a row of five buttons. The buttons in the `all` row act on all objects at once.

| Button | Name | Main uses |
| --- | --- | --- |
| **A** | Action | `zoom` (zoom in on it), `center` (move it to the center), `delete` (delete it), etc. |
| **S** | Show | **Adds** a representation (`cartoon`, `sticks`, `surface`, etc.) |
| **H** | Hide | **Removes** a representation (`everything` removes all of them) |
| **L** | Label | Adds labels (residue name, residue number, etc.) |
| **C** | Color | Changes colors |

> S (Show) *adds*, so the original representation stays. To switch representations, first remove it with H (Hide) and then show the new one with S.

---

## Mouse controls

These are the controls in the default mode (3 Button Viewing).

### Dragging

| Action | Effect |
| --- | --- |
| Left drag | Rotate |
| Wheel button (middle button) drag | Translate |
| Right drag | Zoom in/out |
| Turn the wheel | Adjust the visible depth range (clipping) |

### Clicking

| Action | Effect |
| --- | --- |
| Left click | Adds the residue containing the atom to the selection / removes it if already selected. The selection appears in the object panel as `(sele)` |
| Wheel button click | Makes the clicked atom the center of rotation |
| Right click | Opens a menu (Action menu) for the clicked location |

> If you cannot use a wheel button, for example on a laptop touchpad, you can switch to `Mouse` → `2 Button Viewing` or another mode in the menu. You can check the current assignments in the quick reference below the object panel.

### When the display looks wrong

- The molecule has disappeared: press the `Reset` button, or `A` → `zoom` in the `all` row of the object panel
- Part of the molecule is cut off: turn the wheel to widen the visible range, or press `Reset`

---

## Loading structures

### Load from a file

Use `File` → `Open...` in the menu to open PDB files (`.pdb`), mmCIF files (`.cif`), session files (`.pse`), etc.

As a command:

```
load protein.pdb
```

### Download from the PDB

If you know the PDB ID, you can load the structure directly from the internet. In the menu, it is `File` → `Get PDB...`.

```
fetch 1hsg
```

Below we use **1hsg**, a complex of HIV-1 protease and an inhibitor (indinavir), as the example.

---

## Displaying the protein

Since PyMOL 2.x, right after loading, proteins are automatically shown as ribbons (cartoon), ligands as sticks, and water molecules as small dots (the image in [Window layout](#window-layout)).

To get used to switching representations, let us first remove all representations and then add back only the ribbon display of the protein.

### Using the GUI

1. In the `1hsg` row of the object panel, click **H** → `everything` (remove all representations)
2. In the same row, click **S** → `cartoon` (ribbon display)

### Using commands

```
hide everything
show cartoon
```

With `show_as`, you can write "remove the current representations and show only the given one" in a single line.

```
show_as cartoon
```

### Main representations

| Representation | Appearance | Main use |
| --- | --- | --- |
| `lines` | Thin lines | Lightweight check of how atoms are connected |
| `sticks` | Sticks | Viewing small molecules and side chains |
| `spheres` | Spheres the size of atoms | Seeing the size and packing of molecules |
| `cartoon` | Ribbon | Viewing the overall structure of a protein (helices, sheets) |
| `surface` | Molecular surface | Viewing the shape of pockets and surface properties |

---

## Displaying non-protein molecules (ligands, etc.)

After the steps above (remove everything, then show `cartoon`), the ligand is no longer visible, because `cartoon` only works on proteins and nucleic acids. Select the ligand and show it as `sticks`.

### Using the GUI

1. Check `Display` → `Sequence` in the menu (the sequence appears at the top of the viewer)
2. Scroll the sequence to the right and click the ligand `MK1`, right after the sequence of the protein (chain B) (the `HOH` entries after it are water molecules)
   - The selected part is highlighted with pink dots in the viewer, and `(sele)` appears in the object panel
3. In the `(sele)` row of the object panel, click **S** → `sticks`

You can also select the ligand by left-clicking one of its atoms directly in the viewer.

### Using commands

`organic` is a keyword meaning "organic molecules other than proteins, nucleic acids and water".

```
show sticks, organic
```

You can also select by residue name and give the selection a name.

```
select lig, resn MK1
show sticks, lig
```

### Changing colors

In the GUI, choose from **C** in the object panel. As commands:

```
# Make the protein grey
color grey80, polymer
# Ligand carbons green, other elements colored by element
util.cbag organic
```

### Clearing the selection

Left-click an empty area of the viewer, or press the `Deselect` button.

```
deselect
```

---

## Saving images

### Using the GUI

1. For a white background, choose `Display` → `Background` → `White` in the menu
2. Press the `Draw/Ray` button, set the size, and press `Ray`
   - Ray (ray tracing) computes shadows and highlights nicely. Images for papers and slides should be ray traced before saving
3. Save it as a PNG file with `Save Image to File`

You can also save from `File` → `Export Image As` → `PNG...` in the menu.

> If you rotate the molecule after Ray, the display returns to normal. Always Ray right before saving.

### Using commands

With `ray=1` in `png`, PyMOL ray traces before saving.

```
bg_color white
png 1hsg.png, width=1200, height=900, dpi=300, ray=1
```

For a transparent background, run the following before saving.

```
set ray_opaque_background, 0
```

---

## Saving sessions

A session file (`.pse`) stores **the entire working state**: loaded molecules, representations, colors, view, and so on. Save one so that you can resume work or remake figures later.

### Using the GUI

Use `File` → `Save Session As...` in the menu to save a `.pse` file. To open it, choose that `.pse` with `File` → `Open...`.

### Using commands

```
# Save
save 1hsg.pse
# Open
load 1hsg.pse
```

> `save` chooses the format from the extension. `save 1hsg_edit.pdb` writes a PDB file (in this case the display state is not saved).

---

## Summary: the steps so far as commands

The steps so far can be combined into the following script. Save it as `basic.pml` and type `@basic.pml` on the PyMOL command line, or run `pymol basic.pml` in the terminal, and you get the same figure.

```
# basic.pml
fetch 1hsg
hide everything
show cartoon
show sticks, organic
color grey80, polymer
util.cbag organic
orient
bg_color white
png 1hsg.png, width=1200, height=900, dpi=300, ray=1
save 1hsg.pse
```

Learn the operations by trying them in the GUI, and turn fixed procedures into commands or scripts. Then you can remake the same figure as many times as you like.
