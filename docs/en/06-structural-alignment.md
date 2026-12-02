# 06. Structural Alignment

When you compare different crystal structures of the same protein (for example, with different bound drugs) or structures of similar proteins, you **superimpose** the two structures.

The goal of this chapter is to be able to make figures like **Q6 (Align)** of [Fig 3A of the reference paper](08-final-exercise.md).

---

## Loading multiple structures

`fetch` accepts several PDB IDs at once, separated by spaces.

```
fetch 2a65 4m48
```

Each loaded structure becomes a separate **object** and is listed in the object panel. To operate on one, specify it by object name.

```
color grey70, 2a65
color magenta, 4m48
show cartoon, 4m48 and chain A
```

Clicking a name in the object panel toggles that object on and off. The commands are `disable 4m48` (hide) and `enable 4m48` (show).

### Coordinates differ from structure to structure

Each PDB structure is written in the coordinate system determined in its own experiment. Even for the same protein, structures loaded separately are often shown **in different positions or orientations**.

For example, if you load the two LeuT crystal structures 2a65 and 2qju as they are, they appear far apart in the viewer. Alignment is what lets you overlay and compare them.

---

## Aligning: `align` / `super`

```
align structure-to-move, reference-structure
```

The first structure moves and is superimposed onto the second. The second structure does not move.

```
fetch 2a65 2qju
align 2qju, 2a65
```

### The difference between `align` and `super`

| Command | Method | Suitable for |
| --- | --- | --- |
| `align` | First aligns the **amino acid sequences** to determine corresponding residues, then superimposes the coordinates | The same protein, or proteins with very similar sequences |
| `super` | Finds corresponding residues from the **3D shape** alone, without using the sequence, and superimposes them | Proteins whose sequences are not very similar but whose shapes are |

Both are written the same way.

```
super 4m48 and chain A, 2a65
```

> There is also `cealign reference-structure, structure-to-move`, another command that superimposes by shape alone. Note that **its argument order is the reverse of `align` / `super`**.

In the GUI, you can run `align` with **A** → `align` → `to molecule (*/CA)` → reference structure name on the structure to move (this superimposes using only the α carbons).

### Reading the result: RMSD

When you run an alignment, a result like the following appears in the log.

```
 Executive: RMSD =    0.115 (3415 to 3415 atoms)
```

| Part | Meaning |
| --- | --- |
| `RMSD = 0.115` | The typical size of the deviation between superimposed atoms (Å). The smaller, the better the overlap |
| `(3415 to 3415 atoms)` | The number of atoms finally used for the superposition |

`align` and `super` repeat the superposition several times, each time removing atoms whose deviation is too large (`atoms rejected during cycle ...` in the log). The final RMSD is therefore a value for **only the well-superimposed part**. Check the number of atoms used together with the RMSD.

Rough guidelines:

| RMSD | Interpretation |
| --- | --- |
| About 0.5 Å or less | Almost the same structure (e.g. different crystal structures of the same protein) |
| About 1–3 Å | Similar overall shape, but with detailed differences (e.g. similar proteins) |

### Example: LeuT and the dopamine transporter

4m48 is the structure of the *Drosophila* dopamine transporter. It is a transporter in the same family as LeuT; its sequence is not very similar, but its overall shape is very similar.

Besides the transporter (chain A), 4m48 contains an antibody fragment (chains H and L) bound to it for crystallization. Use only chain A of the transporter for alignment and display.

```
# RMSD = 2.819 (2159 to 2159 atoms)
align 4m48 and chain A, 2a65
# RMSD = 2.323 (2343 to 2343 atoms)
super 4m48 and chain A, 2a65
```

Compared with two structures of the same protein (2a65 and 2qju, RMSD about 0.1 Å), the RMSD is much larger. Also, `super`, which does not use the sequence, superimposes using more atoms.

---

## Review exercise: making an alignment figure

This page shows **only the finished figure and the conditions**. Work out the steps yourself by looking back at the explanations in this chapter and chapter 04.

### Names used in this exercise

| Structure | Target | Residue name | Chain |
| --- | --- | --- | --- |
| 2a65 | LeuT (protein) | | A |
| 4m48 | Dopamine transporter (used for alignment and display) | | A |
| 4m48 | Antibody (not shown) | | H, L |
| 4m48 | Small molecules (not shown) | `NA` (Na⁺), `CL` (Cl⁻), `21B` (nortriptyline), `CLR` (cholesterol), `HOH` (water) | A |

How to look up names, and the names in other structures, are summarized in [Appendix: List of Names and How to Look Them Up](appendix-names.md).

### Preparation

Create `ex06.pml` with the following content, and add your own commands after it.

```
reinitialize
fetch 2a65 4m48
bg_color white
```

### Practice Q6: Superimposing LeuT and the dopamine transporter

![Finished figure for practice Q6](../images/06-practice-q6.png)

- [ ] Superimpose chain A of 4m48 onto 2a65 (use `super`)
- [ ] 2a65 is a grey (`grey70`) ribbon and 4m48 a magenta (`magenta`) ribbon
- [ ] The antibody (chains H and L), water, ions and small molecules of 4m48 are not shown
- [ ] Both structures fit entirely on the screen
- [ ] Save as scene `Q6`
- [ ] Check the RMSD and the number of atoms in the log, and compare them with the result of using `align`

<details>
<summary>Example answer (click to show)</summary>

This is just one possible answer. Other ways of writing it or other orientations are fine as long as the conditions are met.

An example of `ex06.pml`:

```
reinitialize
fetch 2a65 4m48
bg_color white

# ===== Practice Q6: Superimposing LeuT and the dopamine transporter =====
hide everything

# Superimpose chain A of 4m48 onto 2a65 (RMSD and atom count appear in the log)
super 4m48 and chain A, 2a65
# For comparison: with align (even after moving, it just superimposes again, so it does not affect the result)
# align 4m48 and chain A, 2a65

show cartoon, 2a65 and polymer
# The antibody (chains H, L) is not shown
show cartoon, 4m48 and chain A and polymer
color grey70, 2a65
color magenta, 4m48
orient 2a65 and polymer
scene Q6, store
```

</details>

### Checking

- The orientation and zoom do not have to match the finished figure exactly. If the conditions are met, you are done.
- Look for parts where the two structures overlap well and parts where they differ (helices in different positions, loops present in only one of them, etc.).
