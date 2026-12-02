# 03. Exercise: Making Figures

Using only the operations you learned in [02. Basic Operations](02-basic-operations.md), make two figures of hemoglobin.

This page shows **only the finished figures and the conditions**. There are no step-by-step instructions, so look back at chapter 02 and work them out yourself. You may use the GUI or commands.

## Subject: hemoglobin (PDB ID: 4hhb)

This is the crystal structure of human deoxyhemoglobin.

| Item | Details |
| --- | --- |
| Chains | 4. Chains A and C are α subunits; chains B and D are β subunits |
| Heme | One per chain, 4 in total. Residue name `HEM` (number 142 in chains A and C, 148 in chains B and D). There is an iron (Fe) atom at the center |
| Phosphate ion | Residue name `PO4` (one each in chains B and D, number 147). In this structure only the phosphorus atom is recorded, so it is shown as a small sphere when loaded |
| Water molecules | Residue name `HOH`. Shown as small red dots when loaded |

How to look up names, and the names in other structures, are summarized in [Appendix: List of Names and How to Look Them Up](appendix-names.md).

## Preparation: load the structure

Launch PyMOL and load 4hhb in one of the following ways.

- **GUI**: Open `File` → `Get PDB...` in the menu, type `4hhb` in the PDB ID field, and press `Download`
- **Command**: Type the following on the command line

  ```
  fetch 4hhb
  ```

You are ready when `4hhb` appears in the object panel and the structure is shown in the viewer.

> Make Task 1 and Task 2 separately. When Task 1 is done, save the session before starting Task 2. `File` → `Reinitialize` → `Everything` in the menu (or the command `reinitialize`) returns PyMOL to its initial state; load 4hhb again and you can start from a clean slate.

---

## Task 1: Figure of the whole hemoglobin

### Finished figure

![Finished figure for Task 1](../images/03-task1-goal.png)

### Conditions

- [ ] The background is white
- [ ] The protein is shown as ribbons (cartoon), with each of the 4 chains in a different color
- [ ] The 4 hemes are shown as sticks, with carbon yellow, nitrogen blue and oxygen red
- [ ] Water molecules and phosphate ions (`PO4`) are not shown
- [ ] All 4 chains and hemes fit on the screen
- [ ] A ray-traced image is saved as `4hhb_overview.png`
- [ ] The session is saved as `4hhb_overview.pse`

<details>
<summary>Example answer (click to show)</summary>

This is just one possible answer. Other ways of writing it or other orientations are fine as long as the conditions are met.

If you used the GUI, the same steps written as commands look like this (the comments describe the corresponding GUI operations).

```
reinitialize
fetch 4hhb
bg_color white
# Keep the background white even when run without the GUI (pymol -c) (see chapter 09)
set ray_opaque_background, 1

# Remove all representations, then show only what is needed (water and phosphate ions are not shown)
hide everything
show cartoon, polymer
# Color by chain (GUI: C → by chain → by chain)
util.cbc polymer

# Show the hemes as sticks, with carbon yellow and other elements in element colors
show sticks, resn HEM
util.cbay resn HEM

orient
png 4hhb_overview.png, width=1200, height=900, dpi=150, ray=1
save 4hhb_overview.pse
```

</details>

---

## Task 2: Close-up of the heme binding site

A close-up of the heme of an α subunit (chain A) and the two histidines that sandwich it from above and below.

| Residue | Role |
| --- | --- |
| HIS-87 (chain A, number 87) | Proximal histidine. Directly bonded to the heme iron |
| HIS-58 (chain A, number 58) | Distal histidine. On the opposite side of the heme, near where oxygen binds |

### Finished figure

![Finished figure for Task 2](../images/03-task2-goal.png)

### Conditions

- [ ] The background is white
- [ ] Only chain A is shown (chains B, C, D, water molecules and phosphate ions are not shown)
- [ ] Chain A is shown as a ribbon, in grey
- [ ] The heme of chain A is shown as sticks, with carbon yellow
- [ ] The side chains of HIS-58 and HIS-87 are shown as sticks, with carbon green
- [ ] HIS-58 and HIS-87 are labeled with their residue name and residue number
- [ ] The heme and the two histidines are shown large in the center of the screen, and you can see the histidines sandwiching the heme from above and below
- [ ] A ray-traced image is saved as `4hhb_heme_site.png`
- [ ] The session is saved as `4hhb_heme_site.pse`

<details>
<summary>Example answer (click to show)</summary>

This is just one possible answer. Other ways of writing it or other orientations are fine as long as the conditions are met.

If you used the GUI, the same steps written as commands look like this (the comments describe the corresponding GUI operations).

```
reinitialize
fetch 4hhb
bg_color white
# Keep the background white even when run without the GUI (pymol -c) (see chapter 09)
set ray_opaque_background, 1

# Show only chain A as a ribbon, in grey
hide everything
show cartoon, chain A and polymer
color grey80, chain A and polymer

# Show the heme of chain A as sticks, with carbon yellow
show sticks, chain A and resn HEM
util.cbay chain A and resn HEM

# Show the side chains of HIS-58 and HIS-87 as sticks, with carbon green
select his_site, chain A and resn HIS and resi 58+87
show sticks, his_site and not name N+C+O
util.cbag his_site

# Labels with residue name and residue number (same format as GUI: L → residues)
label his_site and name CA, "%s-%s" % (resn, resi)
set label_color, black
set label_size, 24
# Move the labels toward the camera so the ribbon does not hide them (see chapter 09)
set label_position, (0, 0, 8)

# Turn to view the heme from the side, and zoom in
orient chain A and resn HEM
turn x, 90
zoom (chain A and resn HEM) or his_site, 6
deselect

png 4hhb_heme_site.png, width=1200, height=900, dpi=150, ray=1
save 4hhb_heme_site.pse
```

</details>

---

## Checking

- The orientation, zoom and label positions do not have to match the finished figures exactly. **If the conditions are met, you are done.**
- Also reopen the saved `.pse` files and check that your work comes back exactly as it was.
- If you get stuck, reread the relevant sections of [02. Basic Operations](02-basic-operations.md) (the A / S / H / L / C buttons in the object panel, selection, saving images and sessions).
