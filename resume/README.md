# Resume

LaTeX source for Md Abu Sayed Shaun's resume.

## Setup (Linux)

1. Install the LaTeX toolchain:

   ```bash
   sudo apt update
   sudo apt install texlive-latex-extra texlive-fonts-recommended texlive-latex-recommended latexmk
   ```

2. (VS Code) Install the **LaTeX Workshop** extension:

   ```bash
   code --install-extension james-yu.latex-workshop
   ```

   It auto-compiles on save and shows a PDF preview inside VS Code.

## Build

From the repo root:

```bash
make resume
```

Output: `resume/sayed_shaun_resume.pdf`
