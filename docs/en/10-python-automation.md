# 10. Automating with Python

PyMOL is written in Python, and every PyMOL command can be called from Python. With Python you can do the following, which `.pml` scripts cannot:

- Repeat the same processing over multiple structures with a **loop**
- Extract atom and residue information and **save it as a table (CSV)**
- Change what you do depending on conditions

This chapter assumes you know the basics of Python (variables, `for` loops, lists), and covers how to use PyMOL from Python. It also covers exporting structure files and recording your operations (logs).

> Reference: "Saving work" and "Scripting" in [PyMOL Wiki - Practical Pymol for Beginners](https://wiki.pymol.org/index.php/Practical_Pymol_for_Beginners)

---

## Mapping commands to Python

In Python, PyMOL commands become functions of the form `cmd.command_name(arguments, ...)`. Arguments are strings enclosed in `"..."`.

| PyMOL command | Python |
| --- | --- |
| `fetch 2a65` | `cmd.fetch("2a65")` |
| `show sticks, resn LEU` | `cmd.show("sticks", "resn LEU")` |
| `color red, chain A` | `cmd.color("red", "chain A")` |
| `set ray_trace_mode, 1` | `cmd.set("ray_trace_mode", 1)` |
| `png a.png, width=800, ray=1` | `cmd.png("a.png", width=800, ray=1)` |
| `util.cbag organic` | `cmd.util.cbag("organic")` |

In addition, in Python you can extract information about a structure using functions that **return values**.

| Function | Return value |
| --- | --- |
| `cmd.count_atoms("selection")` | Number of atoms |
| `cmd.get_distance("atom1", "atom2")` | Distance between two atoms (Å) |
| `cmd.get_chains("object")` | List of chain names |
| `cmd.get_names()` | List of object names |
| `cmd.align("mobile", "reference")` | List of results (the first item is the RMSD) |

---

## Three ways to run Python

### 1. Run a `.py` file

```python
# count_ions.py
from pymol import cmd

for pdb in ["2a65", "2qju"]:
    cmd.fetch(pdb)
    n = cmd.count_atoms(f"{pdb} and resn NA")
    print(pdb, "Na+:", n)
```

```bash
pymol -cq count_ions.py      # from the terminal (no GUI)
```

```
# From the PyMOL command line
run count_ions.py
```

### 2. Write Python inside a `.pml`

In a `.pml` script, the lines from `python` to `python end` are run as Python.

```
fetch 2a65
python
n = cmd.count_atoms("resn NA")
print("Na+:", n)
python end
show cartoon
```

### 3. Write a single line on the command line

Lines that cannot be interpreted as PyMOL commands are run as Python.

```
print(cmd.count_atoms("resn NA"))
```

---

## Extracting atom information: `cmd.iterate`

`cmd.iterate` runs an expression for each atom in the selection. Inside the expression, you can use attributes such as `resn`, `resi`, `chain`, `name`, `b` (B-factor), `q` (occupancy) and `elem` as variables.

To receive the results, pass a dictionary with `space` and append to a list inside it.

```python
residues = []
cmd.iterate("2a65 and polymer and name CA and resi 5-8",
            "residues.append((resn, resi, round(b, 2)))",
            space={"residues": residues})
print(residues)
# [('ARG', '5', 32.05), ('GLU', '6', 29.05), ('HIS', '7', 27.01), ('TRP', '8', 24.99)]
```

> With `name CA`, only one atom (the α carbon) per residue is targeted, so you get a list of residues.

> If you use a single letter such as `s` or `b` as a variable name in the expression, it clashes with PyMOL's own names (`s` is settings, `b` is the B-factor). Use meaningful names such as `residues`.

Inside a `.pml` or from the command line, you can use a container called `stored` and omit `space`.

```
python
from pymol import stored
stored.res = []
cmd.iterate("resn NA", "stored.res.append(resi)")
print(stored.res)
python end
```

---

## Saving results to CSV

With Python's `csv` module, you can save the extracted information as a table, which you can open in Excel and similar programs.

```python
import csv
from pymol import cmd

cmd.fetch("2a65")
rows = []
cmd.iterate("2a65 and polymer and name CA and b > 50",
            "rows.append([resn, resi, round(b, 1)])",
            space={"rows": rows})

with open("high_b.csv", "w", newline="") as f:
    writer = csv.writer(f)
    writer.writerow(["resn", "resi", "b"])     # header row
    writer.writerows(rows)
```

---

## Processing multiple structures at once

Processing PDB IDs one after another in a `for` loop lets you repeat the same figure or analysis for any number of structures. If you start each time by clearing the state with `cmd.reinitialize()`, the previous structure has no effect.

```python
from pymol import cmd

for pdb in ["2a65", "2qju", "2q6h"]:
    cmd.reinitialize()
    cmd.fetch(pdb)
    cmd.bg_color("white")
    cmd.set("ray_opaque_background", 1)
    cmd.hide("everything")
    cmd.show("cartoon", "polymer")
    cmd.orient("polymer")
    cmd.png(f"{pdb}_overview.png", width=1200, height=900, ray=1)
```

> `f"{pdb}_overview.png"` is a Python f-string; the `{pdb}` part is replaced by the variable's value. It is also handy for building selection strings (e.g. `f"{pdb} and resn NA"`).

---

## Exporting structure files: `save`

`save` can write **only the selected part** to a file, in the format matching the extension.

```
# Only the protein, in PDB format
save leut_protein.pdb, 2a65 and polymer
# In mmCIF format
save leut_protein.cif, 2a65 and polymer
# Only the substrate, in SDF format (for small molecules)
save leucine.sdf, resn LEU and not polymer
# Only the water molecules
save waters.pdb, resn HOH
```

| Extension | Format | Main use |
| --- | --- | --- |
| `.pdb` | PDB | Readable by many programs |
| `.cif` | mmCIF | Handles large structures; the current standard format of the PDB |
| `.sdf` / `.mol2` | Small-molecule formats | Passing small molecules to software such as docking programs |
| `.pse` | PyMOL session | Saves the whole PyMOL working state |

If you `save` after an alignment (chapter 06), the structure is saved with **the coordinates after moving**. This is handy when you want to use the superimposed structures in other software.

### Splitting objects: `create` / `extract`

| Command | Effect |
| --- | --- |
| `create new-name, selection` | **Copies** the selected part to make a new object (the original stays as is) |
| `extract new-name, selection` | **Cuts out** the selected part from the original object and makes it a new object |

```
# Separate the Na⁺ from 2a65 into another object
extract na_ions, resn NA
```

---

## Recording operations: `log_open`

After you run `log_open`, **commands you type on the command line** from then on are recorded in a file. Use it when you want to keep the steps you worked out by trial and error in the GUI as a script.

```
log_open mywork.pml
fetch 2a65
color red, resn NA
log_close
```

The recorded `mywork.pml` looks like this:

```
fetch 2a65, async=0
color red, resn NA
log_close
```

Running it with `@mywork.pml` reproduces the same operations.

> The contents of scripts run with `@` are not recorded.

---

## Review exercise: examining Na⁺ binding sites in bulk

For three crystal structures of LeuT (2a65, 2qju, 2q6h), write a Python script `ion_sites.py` that examines the atoms coordinating Na⁺ and summarizes them in a table and images.

This page shows **only the expected output and the conditions**.

### Names used in this exercise

| Structure | Residue numbers of the sodium ions (`NA`) | Other molecules |
| --- | --- | --- |
| 2a65 | 751, 752 | `CL` 753, `LEU` 601, `BOG`, `HOH` |
| 2qju | 701, 702 | `CL` 703, `LEU` 601, `DSM` 801, `BOG`, `HOH` |
| 2q6h | 751, 752 | `LEU` 601, `CXX` 801 and 802 (clomipramine), `BOG`, `HOH` (no Cl⁻) |

The residue numbers of Na⁺ differ from structure to structure, so if you look them up from the residue name `NA` in the script instead of writing the numbers directly, it works for any structure. The `atom` column of the CSV holds the atom name (`O`, `OG1`, `OD1`, etc.).

How to look up names, and the names in other structures, are summarized in [Appendix: List of Names and How to Look Them Up](appendix-names.md).

### Conditions

- [ ] It can be run with `pymol -cq ion_sites.py` (no GUI)
- [ ] The three structures are processed in turn with a `for` loop
- [ ] For each Na⁺ of each structure, find the protein atoms **within 3.0 Å**
- [ ] Save the results to `ion_sites.csv`. The columns are `pdb, ion_resi, resn, resi, atom, distance` (distance to 2 decimal places)
- [ ] For each structure, save a close-up image `<PDB ID>_na_site.png` (white background) of the 2 Na⁺ ions (purple spheres) and the side chains of the coordinating residues (sticks)

### Expected output

`ion_sites.csv` has **33 rows**, excluding the header. The beginning is as follows (for the 2 Na⁺ ions of 2a65).

```
pdb,ion_resi,resn,resi,atom,distance
2a65,751,GLY,20,O,2.23
2a65,751,VAL,23,O,2.15
2a65,751,ALA,351,O,2.28
2a65,751,THR,354,OG1,2.25
2a65,751,SER,355,N,2.92
2a65,751,SER,355,OG,2.35
2a65,752,ALA,22,O,2.18
2a65,752,ASN,27,OD1,2.22
2a65,752,THR,254,O,2.31
2a65,752,THR,254,OG1,2.42
2a65,752,ASN,286,OD1,2.53
...
```

Example image (orientation and zoom do not have to be the same):

![Example output of the review exercise](../images/10-example-output.png)

<details>
<summary>Example answer (click to show)</summary>

This is just one possible answer. Other ways of writing it or other orientations are fine as long as the conditions are met.

An example of `ion_sites.py`:

```python
import csv
from pymol import cmd

PDB_IDS = ["2a65", "2qju", "2q6h"]
CUTOFF = 3.0

rows = []
for pdb in PDB_IDS:
    cmd.reinitialize()
    cmd.fetch(pdb)
    ions = []
    cmd.iterate(f"{pdb} and resn NA", "ions.append(resi)", space={"ions": ions})
    for ion in ions:
        ion_sel = f"{pdb} and resn NA and resi {ion}"
        atoms = []
        cmd.iterate(f"({pdb} and polymer) within {CUTOFF} of ({ion_sel})",
                    "atoms.append((resn, resi, name))", space={"atoms": atoms})
        for resn, resi, name in atoms:
            d = cmd.get_distance(f"{pdb} and polymer and resi {resi} and name {name}", ion_sel)
            rows.append([pdb, ion, resn, resi, name, round(d, 2)])
    # image
    cmd.bg_color("white")
    cmd.set("ray_opaque_background", 1)
    cmd.hide("everything")
    cmd.show("cartoon", f"{pdb} and polymer")
    cmd.color("palegreen", f"{pdb} and polymer")
    cmd.show("spheres", f"{pdb} and resn NA")
    cmd.color("purple", f"{pdb} and resn NA")
    site = f"byres (({pdb} and polymer) within {CUTOFF} of ({pdb} and resn NA))"
    cmd.show("sticks", f"{site} and not name N+C+O")
    cmd.util.cbag(site)
    cmd.orient(f"{pdb} and resn NA")
    cmd.zoom(f"{pdb} and resn NA", 6)
    cmd.clip("slab", 16)
    cmd.png(f"{pdb}_na_site.png", width=800, height=800, ray=1)

with open("ion_sites.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["pdb", "ion_resi", "resn", "resi", "atom", "distance"])
    w.writerows(rows)
print(len(rows), "rows written")
```

</details>

### Checking

- Are the residues coordinating Na⁺ the same in the three structures? How different are the distances?
- In 2qju, the residue numbers of Na⁺ (`ion_resi`) differ from the other two. Even for the same ion, the numbering can differ from structure to structure.
