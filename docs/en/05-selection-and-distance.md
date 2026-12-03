# 05. Advanced Selection and Measuring Distances

This chapter covers selection and measurement for *analyzing* structures.

- Specifying a single atom precisely
- Measuring the distance between two atoms
- Selecting "residues within X Å of a molecule"

The goal of this chapter is to be able to make figures like **Q4 (measuring a distance) and Q5 (selecting nearby residues)** of [Fig 3A of the reference paper](08-final-exercise.md). The subject is LeuT (2a65), as in chapter 04.

For the basics of selection (`chain`, `resi`, `resn`, `name`, `and / or / not`, etc.), see [chapter 04](04-commands-and-scripts.md#selection-syntax).

---

## Selecting a single atom

To measure a distance, you first need to specify each end **atom** individually. Combine the residue number and the atom name.

```
# The ND2 atom of residue 179
resi 179 and name ND2
chain A and resi 112 and name OE2
```

The same specification can also be written as `/object/segment/chain/residue-number/atom-name` (an empty field means "not specified").

```
/2a65//A/179/ND2
```

### Finding atom names

When you click an atom in the viewer, its atom name is shown in the log (e.g. in ``You clicked /2a65/A/A/ASN`179/ND2``, the final ``ND2`` is the atom name).

The main atom names are as follows.

| Atom name | Meaning |
| --- | --- |
| `N`, `CA`, `C`, `O` | Backbone atoms (CA is the α carbon) |
| `CB`, `CG`, `CD`… | Side-chain carbons (B, G, D, E, Z in order of distance from the α carbon) |
| `OD1`, `OD2` | Oxygens of the side-chain carboxyl group of Asp |
| `OE1`, `OE2` | Oxygens of the side-chain carboxyl group of Glu |
| `ND2` / `OD1` | Nitrogen / oxygen of the side-chain amide group of Asn |
| `NE2` / `OE1` | Nitrogen / oxygen of the side-chain amide group of Gln |

---

## Measuring distances: `distance`

```
distance name, selection-of-atom1, selection-of-atom2
```

```
distance d1, resi 179 and name ND2, resi 112 and name OE2
```

A yellow dashed line is drawn between the two atoms, with a label showing the distance (Å). A **distance object** named `d1` is added to the object panel.

| Task | Command |
| --- | --- |
| Print only the distance value to the log | `print(cmd.get_distance("resi 179 and name ND2", "resi 112 and name OE2"))` |
| Hide / show the label | `hide labels, d1` / `show labels, d1` |
| Change the number of decimal places | `set label_distance_digits, 2` |
| Delete the distance object | `delete d1` |

> If a selection contains several atoms, many lines are drawn between nearby pairs of atoms, and you can no longer tell which distance you measured. When you want just one line, narrow both selections down to a single atom.

### Measuring in the GUI

Choose `Wizard` → `Measurement` in the menu to enter measurement mode. Click two atoms in the viewer in turn, and the distance between them is shown. When you are done, press `Done` in the panel that appears at the bottom right.

### Finding hydrogen bonds

With `mode=2`, PyMOL shows all **polar contacts (hydrogen bond candidates)** between the two given selections at once.

```
distance hb, resn LEU and not polymer, polymer, mode=2
```

In the GUI, you can do the same from an object's or selection's **A** → `find` → `polar contacts` by choosing the target (`within selection`, etc.).

---

## Selecting by distance: `within` / `around`

"Atoms near a molecule" are selected as follows.

| Syntax | Meaning |
| --- | --- |
| `A within X of B` | Atoms of A that are within X Å of B |
| `B around X` | Atoms within X Å of B (not including B itself) |
| `B expand X` | Atoms within X Å of B (including B itself) |

```
select near_atoms, polymer within 6 of resn NA
```

This selects "protein atoms within 6 Å of Na⁺". In 2a65 that is 96 atoms.

## Expanding to whole residues: `byres`

`within` selects **atoms**. If only some of a residue's atoms are within 6 Å, that residue is selected in a cut-off state. Shown as sticks, it looks as if only part of a side chain is floating in space.

Adding `byres` expands the selection to the **whole residues** that contain the selected atoms.

```
select near_na, byres (polymer within 6 of resn NA)
```

In 2a65, 25 residues (177 atoms) are selected.

> Similarly, adding `bychain` expands to whole chains.

### Showing only side chains

When you show nearby residues as sticks, showing the backbone atoms too makes the figure cluttered. When shown together with a ribbon, it is easier to see if you exclude the backbone atoms and show only the side chains.

```
show sticks, near_na and not name N+C+O
```

---

## Review exercise: making analysis figures

Using 2a65, make the following two figures and save each as a scene.

This page shows **only the finished figures and the conditions**. Work out the steps yourself by looking back at the explanations in this chapter and chapter 04.

### Names used in this exercise

| Target | Residue name | Chain | Residue number | Atom name |
| --- | --- | --- | --- | --- |
| Residue 1 for distance measurement | `ASN` | A | 179 | `ND2` (nitrogen of the side-chain amide group) |
| Residue 2 for distance measurement | `GLU` | A | 112 | `OE2` (oxygen of the side-chain carboxyl group) |
| Substrate leucine | `LEU` | A | 601 | |
| Backbone atoms | | | | `N`, `C`, `O` |

How to look up names, and the names in other structures, are summarized in [Appendix: List of Names and How to Look Them Up](appendix-names.md).

### Preparation

Create `ex05.pml` with the following content, and add your own commands after it.

```
reinitialize
fetch 2a65
bg_color white
```

Finally, check that the two scenes are correctly reproduced even when you rerun the script from the beginning with `@ex05.pml`.

### Practice Q4: Measuring a distance

![Finished figure for practice Q4](../images/05-practice-q4.png)

- [ ] The protein is a pale green (`palegreen`) ribbon
- [ ] Show the side chains of ASN-179 and GLU-112 as sticks, with carbon green
- [ ] Measure the distance between the side-chain nitrogen (ND2) of ASN-179 and the side-chain oxygen (OE2) of GLU-112, and show the dashed line and the value
- [ ] Also check the distance value (about 2.9 Å) in the log
- [ ] The two residues and the dashed line appear large in the center of the screen
- [ ] Save as scene `Q4`

### Practice Q5: Selecting the residues around the substrate

![Finished figure for practice Q5](../images/05-practice-q5.png)

- [ ] The protein is a pale green ribbon
- [ ] Show the substrate leucine (`LEU` 601) as sticks, with carbon yellow
- [ ] Select, as whole residues, the residues with atoms **within 4 Å** of the substrate, and give the selection a name
- [ ] Show the side chains of those residues as sticks, with carbon green (there are 13 residues)
- [ ] The substrate is at the center of the screen
- [ ] Save as scene `Q5`

<details>
<summary>Example answer (click to show)</summary>

This is just one possible answer. Other ways of writing it or other orientations are fine as long as the conditions are met.

An example of `ex05.pml`:

```
reinitialize
fetch 2a65
bg_color white

# ===== Practice Q4: Measuring a distance =====
hide everything
select pair, polymer and resi 112+179
show cartoon, polymer
color palegreen, polymer
show sticks, pair and not name N+C+O
util.cbag pair
distance d_q4, resi 179 and name ND2, resi 112 and name OE2
print(cmd.get_distance("resi 179 and name ND2", "resi 112 and name OE2"))
orient pair
zoom pair, 3
clip slab, 14
deselect
scene Q4, store

# ===== Practice Q5: Selecting the residues around the substrate =====
hide everything
select substrate, resn LEU and not polymer
select near_sub, byres (polymer within 4 of substrate)
# Should be 13
print(cmd.count_atoms("near_sub and name CA"))
show cartoon, polymer
color palegreen, polymer
show sticks, substrate
util.cbay substrate
show sticks, near_sub and not name N+C+O
util.cbag near_sub
orient substrate
zoom substrate, 7
clip slab, 14
deselect
scene Q5, store
```

</details>

### Checking

- The orientation and zoom do not have to match the finished figures exactly. If the conditions are met, you are done.
- You can check the number of residues selected in practice Q5 with `print(cmd.count_atoms("selection-name and name CA"))` (there is one α carbon per residue, so this equals the number of residues).
