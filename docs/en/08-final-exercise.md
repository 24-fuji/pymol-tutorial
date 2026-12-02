# 08. Final Exercise: Reproducing Fig 3A of the Paper

In the exam described in the reference paper (`pymol-tutorial.pdf`, Kjaergaard et al., *The Biophysicist* 2022), students solved 8 tasks in 45 minutes and submitted their answers as a PyMOL script. In this chapter, in the same format, you make the 8 figures in the paper's **Fig 3A** with your own script.

The previous chapters have covered every operation you need. This page shows **only the finished figures and the conditions**. There are no step-by-step instructions, so work them out yourself by looking back at chapters 04–07.

![Finished figures for the final exercise (Q1–Q8)](../images/08-goal-overview.png)

| Question | Content | Main chapter |
| --- | --- | --- |
| Q1 | Overall structure | [04](04-commands-and-scripts.md) |
| Q2 | Showing ions | [04](04-commands-and-scripts.md) |
| Q3 | Showing residues | [04](04-commands-and-scripts.md) |
| Q4 | Measuring a distance | [05](05-selection-and-distance.md) |
| Q5 | Selecting nearby residues | [05](05-selection-and-distance.md) |
| Q6 | Alignment | [06](06-structural-alignment.md) |
| Q7 | Coloring by B-factor | [07](07-color-mapping.md) |
| Q8 | Electrostatic potential | [07](07-color-mapping.md) |

## Subject

We use two crystal structures of the amino acid transporter LeuT.

| PDB ID | Content |
| --- | --- |
| 2a65 | LeuT, with the substrate leucine (`LEU` 601), 2 Na⁺ ions (`NA` 751, 752) and Cl⁻ (`CL` 753) bound |
| 2qju | LeuT, with the antidepressant desipramine (`DSM` 801) bound. Written in a different coordinate system from 2a65 |

Questions that do not say otherwise use 2a65.

### Names used in this exercise

| Structure | Target | Residue name | Chain | Residue number | Atom name |
| --- | --- | --- | --- | --- | --- |
| 2a65 | LeuT (protein) | | A | 1–519 | |
| 2a65 | Sodium ions (Na⁺) | `NA` | A | 751, 752 | |
| 2a65 | Chloride ion (Cl⁻) | `CL` | A | 753 | |
| 2a65 | Substrate leucine | `LEU` | A | 601 | |
| 2a65 | Detergent | `BOG` | A | 701–705 | |
| 2a65 | Water | `HOH` | A | 801– | |
| 2a65 | Residues for Q3 | `ARG`, `TYR`, `ASP` | A | 30, 108, 404 | |
| 2a65 | Residue 1 for Q4 | `GLN` | A | 250 | `NE2` (nitrogen of the side-chain amide group) |
| 2a65 | Residue 2 for Q4 | `GLU` | A | 290 | `OE1` (oxygen of the side-chain carboxyl group) |
| 2qju | LeuT (protein) | | A | 5–515 | |
| 2qju | Molecules not shown | `NA`, `CL`, `LEU`, `DSM` (desipramine), `BOG`, `HOH` | A | | |
| Both | Backbone atoms | | | | `N`, `C`, `O` |

How to look up names, and the names in other structures, are summarized in [Appendix: List of Names and How to Look Them Up](appendix-names.md).

## Preparation: the template script

As in the paper's exam, a template is provided that loads the structures and creates 8 empty scenes.

Copy [`templates/en/fig3a_template.pml`](../../templates/en/fig3a_template.pml) to your working directory and fill in the `# write your commands here` part of each question.

```
# ===== Q1: Overall structure =====
hide everything
# write your commands here

scene Q1, store
```

Each question's block starts with `hide everything`, so it starts with the previous question's display cleared. However, **colors, selections, objects you created, and deleted or moved atoms carry over to the next question**.

When all the scenes are done, remove the `#` from the "Export images" part at the end of the template and run it to export 8 PNG files.

---

## Q1: Overall structure

![Finished figure for Q1](../images/08-goal-q1.png)

- [ ] Show only the protein of 2a65, as a green (`green`) ribbon
- [ ] Ions, substrate, detergent and water are not shown
- [ ] The whole protein fits on the screen

## Q2: Show ions

![Finished figure for Q2](../images/08-goal-q2.png)

- [ ] The protein is a green ribbon
- [ ] Show the 2 Na⁺ ions as purple (`purple`) spheres (Cl⁻ is not shown)
- [ ] The 2 Na⁺ ions appear large in the center of the screen and are not hidden by ribbons in front

## Q3: Show residues

![Finished figure for Q3](../images/08-goal-q3.png)

- [ ] The protein is a pale green (`palegreen`) ribbon
- [ ] Show the **side chains** of the 3 residues ARG-30, TYR-108 and ASP-404 as sticks, with carbon green
- [ ] The 3 residues are in the center of the screen and are not hidden by ribbons in front

> ARG-30 and ASP-404 are known as residues that form the extracellular "gate" of LeuT.

## Q4: Measure distance

![Finished figure for Q4](../images/08-goal-q4.png)

- [ ] The protein is a pale green ribbon
- [ ] Show the side chains of GLN-250 and GLU-290 as sticks, with carbon green
- [ ] Measure the distance between the side-chain nitrogen (NE2) of GLN-250 and the side-chain oxygen (OE1) of GLU-290, and show the dashed line and the value (about 2.9 Å)
- [ ] The two residues and the dashed line appear in the center of the screen

## Q5: Select neighbors

![Finished figure for Q5](../images/08-goal-q5.png)

- [ ] The protein is a pale green ribbon
- [ ] Show the 2 Na⁺ ions as purple spheres
- [ ] Select, as whole residues, the protein residues with atoms **within 6 Å** of Na⁺, and give the selection a name (there are 25 residues)
- [ ] Show the side chains of those residues as sticks, with carbon green
- [ ] Na⁺ is at the center of the screen

## Q6: Align

![Finished figure for Q6](../images/08-goal-q6.png)

- [ ] Superimpose 2qju onto 2a65 with `align` (do not move 2a65)
- [ ] Show only the proteins, 2a65 as a green ribbon and 2qju as a cyan (`cyan`) ribbon
- [ ] Both structures fit entirely on the screen
- [ ] Record the RMSD shown in the log (about 0.1 Å)

## Q7: Map B-factor

![Finished figure for Q7](../images/08-goal-q7.png)

- [ ] Show only the protein of 2a65, as a ribbon
- [ ] Color by B-factor with a blue → white → red gradient
- [ ] Set the color range from 20 (blue) to 45 (red)
- [ ] The whole protein fits on the screen

## Q8: Electrostatics

![Finished figure for Q8](../images/08-goal-q8.png)

- [ ] Calculate the electrostatic potential with **only the protein part** of 2a65 (not including water, ions, substrate or detergent)
- [ ] Show only the surface colored by electrostatic potential (do not show the color bar)
- [ ] The whole protein fits on the screen
- [ ] Even after making Q8, **Na⁺ is still shown when you recall the Q2 and Q5 scenes** (do not break the other scenes)

---

## Checking

- [ ] When you **rerun from the beginning** the script that starts with `reinitialize`, all 8 scenes are correctly reproduced
- [ ] You can switch between the 8 figures with `scene Q1` to `scene Q8`
- [ ] The 8 PNG files (`fig3a_q1.png` to `fig3a_q8.png`) and the session (`fig3a.pse`) are saved

The orientation and zoom do not have to match the finished figures exactly. If the conditions are met, you are done.

In the paper's exam, almost everyone (98%) answered Q1 and Q2 correctly, while the correct-answer rates for Q4 (specifying a single atom, 76%) and Q5 (selecting by distance, 68%) were lower. If you get stuck, look back at "Selecting a single atom" and "Expanding to whole residues" in [chapter 05](05-selection-and-distance.md).

---

## Example answer

<details>
<summary>Example answer (click to show)</summary>

This is just one possible answer. Other ways of writing it or other orientations are fine as long as the conditions are met.

An example of a filled-in `templates/en/fig3a_template.pml`:

```
# fig3a_template.pml (example answer)
reinitialize
fetch 2a65 2qju
bg_color white
# Keep the background white even when run without the GUI (pymol -c) (see chapter 09)
set ray_opaque_background, 1

# ===== Q1: Overall structure =====
hide everything
show cartoon, 2a65 and polymer
color green, 2a65 and polymer
orient 2a65 and polymer
zoom 2a65 and polymer, 5
scene Q1, store

# ===== Q2: Show ions =====
hide everything
show cartoon, 2a65 and polymer
color green, 2a65 and polymer
show spheres, 2a65 and resn NA
color purple, 2a65 and resn NA
orient 2a65 and resn NA
zoom 2a65 and resn NA, 6
clip slab, 16
scene Q2, store

# ===== Q3: Show residues =====
hide everything
select q3res, 2a65 and polymer and resi 30+108+404
show cartoon, 2a65 and polymer
color palegreen, 2a65 and polymer
show sticks, q3res and not name N+C+O
util.cbag q3res
orient q3res
zoom q3res, 3
clip slab, 12
deselect
scene Q3, store

# ===== Q4: Measure distance =====
hide everything
select q4res, 2a65 and polymer and resi 250+290
show cartoon, 2a65 and polymer
color palegreen, 2a65 and polymer
show sticks, q4res and not name N+C+O
util.cbag q4res
distance q4_dist, 2a65 and resi 250 and name NE2, 2a65 and resi 290 and name OE1
print(cmd.get_distance("2a65 and resi 250 and name NE2", "2a65 and resi 290 and name OE1"))
orient q4res
# The orientation from orient depends on the previous view. If the dashed line is hidden, turn to make it visible
turn x, 180
zoom q4res, 3
clip slab, 12
deselect
scene Q4, store

# ===== Q5: Select neighbors =====
hide everything
select q5res, byres (2a65 and polymer within 6 of (2a65 and resn NA))
# Should be 25
print(cmd.count_atoms("q5res and name CA"))
show cartoon, 2a65 and polymer
color palegreen, 2a65 and polymer
show spheres, 2a65 and resn NA
color purple, 2a65 and resn NA
show sticks, q5res and not name N+C+O
util.cbag q5res
orient 2a65 and resn NA
zoom 2a65 and resn NA, 7
clip slab, 16
deselect
scene Q5, store

# ===== Q6: Align =====
hide everything
# Superimpose 2qju onto 2a65 (the RMSD appears in the log)
align 2qju, 2a65
show cartoon, (2a65 or 2qju) and polymer
color green, 2a65
color cyan, 2qju
orient 2a65 and polymer
zoom 2a65 and polymer, 5
scene Q6, store

# ===== Q7: Map B-factor =====
hide everything
show cartoon, 2a65 and polymer
spectrum b, blue_white_red, 2a65 and polymer and name CA, minimum=20, maximum=45
orient 2a65 and polymer
zoom 2a65 and polymer, 5
scene Q7, store

# ===== Q8: Electrostatics =====
hide everything
# Using remove would also delete the Na⁺ in Q2 and Q5, so make a protein-only copy and calculate on it
create leut_prot, 2a65 and polymer
util.protein_vacuum_esp("leut_prot", mode=2)
disable leut_prot_e_pot
hide everything, leut_prot
orient leut_prot
zoom leut_prot, 5
scene Q8, store

# ===== Export images =====
scene Q1, animate=0
png fig3a_q1.png, width=1200, height=1200, dpi=300, ray=1
scene Q2, animate=0
png fig3a_q2.png, width=1200, height=1200, dpi=300, ray=1
scene Q3, animate=0
png fig3a_q3.png, width=1200, height=1200, dpi=300, ray=1
scene Q4, animate=0
png fig3a_q4.png, width=1200, height=1200, dpi=300, ray=1
scene Q5, animate=0
png fig3a_q5.png, width=1200, height=1200, dpi=300, ray=1
scene Q6, animate=0
png fig3a_q6.png, width=1200, height=1200, dpi=300, ray=1
scene Q7, animate=0
png fig3a_q7.png, width=1200, height=1200, dpi=300, ray=1
scene Q8, animate=0
png fig3a_q8.png, width=1200, height=1200, dpi=300, ray=1

# ===== Save the session =====
save fig3a.pse
```

</details>
