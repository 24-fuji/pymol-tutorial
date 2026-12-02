# Appendix: List of Names and How to Look Them Up

When you operate PyMOL with commands, you need to specify names such as **residue names, residue numbers, chains and atom names**. This page lists the names used in the tutorial and explains how to look up names you do not know.

If you get stuck on an exercise, check on this page "what name to select by" before working on the operations.

---

## How names are built up

In PyMOL, every atom has the following names.

| Name | How to write it in a selection | Example |
| --- | --- | --- |
| Object name | The object name itself | `2a65` |
| Chain | `chain` | `chain A` |
| Residue name (3 letters) | `resn` | `resn ASP`, `resn HOH` |
| Residue number | `resi` | `resi 25` |
| Atom name | `name` | `name CA`, `name OD1` |
| Element | `elem` | `elem O` |

Written together, it becomes `/object//chain/residue-number/atom-name` (e.g. `/1hsg//A/25/OD1`).

---

## How to look up names

### Click in the viewer

When you click an atom, its names are shown in the log.

```
 You clicked /1hsg/A/A/ASP`25/OD1
```

`ASP` is the residue name, `25` the residue number and `OD1` the atom name.

### Show the sequence

`Display` → `Sequence` in the menu shows the sequence above the viewer. Protein residues are shown in one-letter codes, and other molecules (ligands, ions, water) by residue name. Clicking selects them.

### List them with commands

```
# List of chains
print(cmd.get_chains("2a65"))

# List of atom names of a specific residue
iterate 2a65 and resi 179, print(resn, resi, name)
```

To list molecules other than protein and water (ligands, ions, etc.), one molecule per line, write the following Python in a `.pml` or paste it on the command line.

```
python
seen = set()
cmd.iterate("not polymer and not solvent", "seen.add((resn, chain, resi))", space={"seen": seen})
for r in sorted(seen): print(*r)
python end
```

For 2a65, it prints the following (residue name, chain, residue number).

```
BOG A 701
BOG A 702
BOG A 703
BOG A 704
BOG A 705
CL A 753
LEU A 601
NA A 751
NA A 752
```

### Look it up on the PDB web page

On RCSB PDB (a URL with the PDB ID appended, like `https://www.rcsb.org/structure/2A65`), the "Small Molecules" section lists the residue names (IDs) and full names of the small molecules in that structure.

---

## Amino acids

| 3-letter | 1-letter | Name | Side-chain atom names (other than backbone N, CA, C, O) |
| --- | --- | --- | --- |
| `ALA` | A | Alanine | CB |
| `ARG` | R | Arginine | CB CG CD NE CZ NH1 NH2 |
| `ASN` | N | Asparagine | CB CG OD1 ND2 |
| `ASP` | D | Aspartic acid | CB CG OD1 OD2 |
| `CYS` | C | Cysteine | CB SG |
| `GLN` | Q | Glutamine | CB CG CD OE1 NE2 |
| `GLU` | E | Glutamic acid | CB CG CD OE1 OE2 |
| `GLY` | G | Glycine | (none) |
| `HIS` | H | Histidine | CB CG ND1 CD2 CE1 NE2 |
| `ILE` | I | Isoleucine | CB CG1 CG2 CD1 |
| `LEU` | L | Leucine | CB CG CD1 CD2 |
| `LYS` | K | Lysine | CB CG CD CE NZ |
| `MET` | M | Methionine | CB CG SD CE |
| `PHE` | F | Phenylalanine | CB CG CD1 CD2 CE1 CE2 CZ |
| `PRO` | P | Proline | CB CG CD |
| `SER` | S | Serine | CB OG |
| `THR` | T | Threonine | CB OG1 CG2 |
| `TRP` | W | Tryptophan | CB CG CD1 CD2 NE1 CE2 CE3 CZ2 CZ3 CH2 |
| `TYR` | Y | Tyrosine | CB CG CD1 CD2 CE1 CE2 CZ OH |
| `VAL` | V | Valine | CB CG1 CG2 |

### How to read atom names

| Atom name | Meaning |
| --- | --- |
| `N`, `CA`, `C`, `O` | Backbone atoms (N: amino nitrogen, CA: α carbon, C: carbonyl carbon, O: carbonyl oxygen) |
| 1st character | Element (C, N, O, S) |
| 2nd character | Position relative to the α carbon. Farther in the order B (β), G (γ), D (δ), E (ε), Z (ζ), H (η) |
| Digit in the 3rd character | Number when there are several at the same position (e.g. `OD1` and `OD2`) |

For example, the oxygens of the side-chain carboxyl group of Asp are `OD1` and `OD2`, and the nitrogen of the side-chain amide group of Asn is `ND2`.

To select **only the side chain**, exclude the backbone atoms.

```
# Keep CA (the side chain appears connected to the ribbon)
resi 25 and not name N+C+O
# Exclude CA too
resi 25 and not name N+CA+C+O
```

---

## Common non-protein molecules

| Residue name | Name | Notes |
| --- | --- | --- |
| `HOH` | Water | In crystal structures, often only the oxygen atom is recorded |
| `NA` | Sodium ion (Na⁺) | |
| `CL` | Chloride ion (Cl⁻) | |
| `K` | Potassium ion (K⁺) | |
| `MG` | Magnesium ion (Mg²⁺) | |
| `CA` | Calcium ion (Ca²⁺) | **Same letters as the atom name `CA` (α carbon)**, so do not confuse `resn CA` with `name CA` |
| `ZN` | Zinc ion (Zn²⁺) | |
| `HEM` | Heme | The atom name of the central iron is `FE` |
| `PO4` | Phosphate ion | |
| `SO4` | Sulfate ion | Often comes from the crystallization solution |
| `GOL` | Glycerol | Often comes from crystallization or cryoprotectant |
| `EDO` | Ethylene glycol | Same as above |

> The residue name of a small molecule (ligand) is a 1–3 (or 5) character ID assigned by the PDB to each compound, and it differs from structure to structure. Many, such as `MK1` and `21B`, do not let you guess what they are from the name, so check them using "How to look up names" above.

### Keywords for selecting by type of molecule

| Keyword | What is selected |
| --- | --- |
| `polymer` | Proteins and nucleic acids |
| `organic` | Organic molecules other than proteins and nucleic acids (ligands, detergents, etc.) |
| `inorganic` | Inorganic substances (ions, etc.) |
| `metals` | Metal ions |
| `solvent` | Water |

---

## Structures used in this tutorial

### 1hsg: HIV-1 protease + indinavir (chapters 02, 09)

| Name | Content |
| --- | --- |
| Chains `A`, `B` | Protease (residues 1–99 each). The two chains together form one enzyme |
| `MK1` (chain B, 902) | The inhibitor indinavir |
| `HOH` | Water |
| `ASP` 25 (chains A and B) | Catalytic residue |

### 4hhb: human deoxyhemoglobin (chapters 03, 07)

| Name | Content |
| --- | --- |
| Chains `A`, `C` | α subunits (residues 1–141) |
| Chains `B`, `D` | β subunits (residues 1–146) |
| `HEM` | Heme. Number 142 in chains A and C, 148 in chains B and D |
| `PO4` | Phosphate ion (one each in chains B and D, number 147. Only the phosphorus atom is recorded) |
| `HOH` | Water |
| `HIS` 58, `HIS` 87 (chain A) | Histidines sandwiching the heme (distal, proximal) |

### 2a65: LeuT + leucine (chapters 04–08, 10, 11)

| Name | Content |
| --- | --- |
| Chain `A` | LeuT (residues 1–519; residues 1–4, 133–134 and 516–519 have no coordinates) |
| `LEU` 601 | The substrate leucine. To distinguish it from the leucines in the protein (61 of them), use `resn LEU and not polymer` |
| `NA` 751, 752 | Sodium ions |
| `CL` 753 | Chloride ion |
| `BOG` 701–705 | Detergent (octyl glucoside) |
| `HOH` 801– | Water |

### 2qju: LeuT + desipramine (chapters 06, 08, 10)

| Name | Content |
| --- | --- |
| Chain `A` | LeuT (residues 5–515) |
| `LEU` 601 | The substrate leucine |
| `NA` 701, 702 | Sodium ions (**numbered differently** from 2a65) |
| `CL` 703 | Chloride ion |
| `DSM` 801 | The antidepressant desipramine |
| `BOG` 901–904 | Detergent |
| `HOH` | Water |

### 2q6h: LeuT + clomipramine (chapter 10)

| Name | Content |
| --- | --- |
| Chain `A` | LeuT |
| `LEU` 601 | The substrate leucine |
| `NA` 751, 752 | Sodium ions (**no Cl⁻**) |
| `CXX` 801, 802 | The antidepressant clomipramine |
| `BOG` 701–705 | Detergent |
| `HOH` | Water |

### 4m48: *Drosophila* dopamine transporter (chapter 06)

| Name | Content |
| --- | --- |
| Chain `A` | Dopamine transporter |
| Chains `H`, `L` | Heavy and light chains of the antibody (Fab) bound for crystallization |
| `NA` 701, 702 | Sodium ions |
| `CL` 703 | Chloride ion |
| `21B` 704 | The antidepressant nortriptyline |
| `CLR` 705 | Cholesterol |
| `HOH` | Water |
