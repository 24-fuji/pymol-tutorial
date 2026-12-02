# 01. Installation and Launching

This chapter shows how to install PyMOL (open-source edition) on WSL2 (Ubuntu) using conda (Miniforge), and how to launch it.

## Prerequisites

| Item | Assumed |
| --- | --- |
| OS | Windows 11 + WSL2 |
| Distribution | Ubuntu 22.04 |
| GUI display | WSLg (included by default in WSL on Windows 11) |

If WSLg is enabled, windows of Linux GUI apps appear directly on the Windows desktop. You do not need to install a separate X server (such as VcXsrv).

If your WSL version is old, update it from PowerShell on the Windows side.

```powershell
wsl --update
wsl --shutdown   # restart to apply
```

## Installation

### 1. Install Miniforge (only if not yet installed)

If `conda --version` works, skip this step.

```bash
cd ~
curl -L -O "https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-$(uname)-$(uname -m).sh"
bash Miniforge3-$(uname)-$(uname -m).sh
```

You can answer `yes` to all the questions during installation. When it finishes, reopen your shell (or run `source ~/.bashrc`) and check:

```bash
conda --version
mamba --version
```

### 2. Create an environment for PyMOL

Install `pymol-open-source` from conda-forge into an environment named `pymol`.

```bash
mamba create -n pymol -c conda-forge pymol-open-source
```

> If you do not have `mamba`, `conda create ...` works the same way (it is just a little slower).

PyQt5, which the GUI needs, is installed along with it as a dependency.

### 3. Check the installation

```bash
conda activate pymol
pymol --version
```

If you see something like the following, the installation succeeded (the version depends on when you install).

```
PyMOL 3.1.0 Open-Source (...)
```

### 4. Register an alias (recommended)

Running `conda activate pymol` every time you want to use the `pymol` command is tedious, so register an alias in `~/.bashrc`.

```bash
echo "alias pymol='~/miniforge3/envs/pymol/bin/pymol'" >> ~/.bashrc
source ~/.bashrc
```

Now you can launch PyMOL with just `pymol`, whichever conda environment is active.

```bash
type pymol
# pymol is aliased to `~/miniforge3/envs/pymol/bin/pymol'
```

> If you installed Miniforge somewhere other than `~/miniforge3`, find the location of the `pymol` environment with `conda env list` and adjust the path.

> The alias only works for the `pymol` command. When you use PyMOL from a Python script with `from pymol import cmd`, run `conda activate pymol` first and then run `python`, as before (see below).

---

## Launching

### Launch with the GUI

```bash
pymol
```

The PyMOL window opens through WSLg. You can also open a file directly.

```bash
pymol protein.pdb
pymol session.pse
```

### Launch without the GUI (batch mode)

Use this when you want to process things without opening a window, for example to export many images at once.

```bash
# Run PyMOL commands directly
pymol -cq -d 'fetch 1crn; print(cmd.count_atoms("all"))'

# Run a script file (.pml or .py)
pymol -cq script.pml
pymol -cq script.py
```

| Option | Meaning |
| --- | --- |
| `-c` | Command-line mode with no GUI (exits when processing is finished) |
| `-q` | Do not show the startup messages |
| `-d 'cmd'` | Run a PyMOL command after startup |
| `-k` | Do not load `~/.pymolrc` or plugins |
| `-K` | With `-c`, keep the prompt open instead of exiting after processing |
| `-R` | Start an RPC server that accepts commands from outside (see below) |

See `pymol --help` for other options.

### Launch so that external programs can control it (`-R`)

When launched with `-R`, PyMOL starts an **XML-RPC server** (port 9123) and accepts commands from other programs.

```bash
pymol -R
```

For example, to control PyMOL from **Claude Code**, launch PyMOL with `-R` and ask Claude Code something like "Load 1hsg and show the ligand as sticks". Claude Code converts the request into commands and sends them to PyMOL. The open PyMOL window changes right away, which is handy when you are building a script while trying out different displays.

From Python, you can control it with the standard library's `xmlrpc.client` like this:

```python
import xmlrpc.client

pymol = xmlrpc.client.ServerProxy("http://localhost:9123")
pymol.do("fetch 1hsg, async=0")     # run a PyMOL command (wait until loading finishes)
pymol.do("show sticks, organic")
print(pymol.get_names())            # ['1hsg']
```

> If port 9123 is already in use, the next numbers (9124, 9125, ...) are used.

> **Caution**: The RPC server has no authentication. It only accepts connections from the same PC (`localhost`), but while it is running, any program on that PC can control PyMOL. Use `-R` only when you need it.

### Use from Python

PyMOL can also be used as a Python module.

```python
# example.py
from pymol import cmd

cmd.fetch("1crn")
cmd.show_as("cartoon")
cmd.png("1crn.png", width=800, height=600, dpi=150, ray=1)
```

```bash
conda activate pymol
python example.py
```

---

## Checking that it works

After installation, check the basic functions with the following command.

```bash
pymol -cq -d 'fetch 1crn; print("atoms:", cmd.count_atoms("all")); png test.png, width=400, height=300, ray=1'
```

- `atoms: 327` is printed → downloading from the PDB (`fetch`) and loading work
- `test.png` is created → rendering (ray tracing) works

Finally, launch with just `pymol`. If the window opens, the GUI works too.

> Running `fetch` saves files such as `1crn.cif` in the current directory. You can change where they are saved with `set fetch_path, /path/to/dir`.

---

## Troubleshooting

### `pymol: command not found`

- If you just registered the alias, run `source ~/.bashrc` or reopen the terminal.
- If you did not register the alias, check that you ran `conda activate pymol`.

### `ModuleNotFoundError: No module named 'pymol'`

You are running the Python script with a `python` outside the `pymol` environment. Run `conda activate pymol` first.

```bash
which python
# OK if it shows ~/miniforge3/envs/pymol/bin/python
```

### The window does not appear / `could not connect to display`

WSLg may not be running.

```bash
echo $DISPLAY          # does it show something like :0?
ls /mnt/wslg           # does the directory exist?
```

If nothing is shown, run `wsl --update` and `wsl --shutdown` on the Windows side, then reopen WSL.

### PyMOL fails to start with OpenGL errors / the screen is completely black

This is often a compatibility problem with the GPU driver. Switching to software rendering usually avoids it.

```bash
LIBGL_ALWAYS_SOFTWARE=1 pymol
```

### Text in the window is too small / too large

On high-resolution displays, set the Qt scale factor.

```bash
QT_SCALE_FACTOR=1.5 pymol
```
