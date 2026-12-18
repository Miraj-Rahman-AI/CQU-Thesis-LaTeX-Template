<div align="center">

# Chongqing University Thesis LaTeX Template

### 重庆大学学位论文 LaTeX 模板

[![LaTeX](https://img.shields.io/badge/LaTeX-008080?style=flat-square&logo=latex&logoColor=white)](https://www.latex-project.org/)
[![Overleaf](https://img.shields.io/badge/Overleaf-47A141?style=flat-square&logo=overleaf&logoColor=white)](https://www.overleaf.com/)
[![TeXstudio](https://img.shields.io/badge/TeXstudio-2E6DB4?style=flat-square)](https://www.texstudio.org/)
[![XeLaTeX](https://img.shields.io/badge/Compiler-XeLaTeX-blue?style=flat-square)](https://www.latex-project.org/)
[![License](https://img.shields.io/badge/License-Apache%202.0-green?style=flat-square)](./LICENSE)
[![University](https://img.shields.io/badge/University-CQU-9B2226?style=flat-square)](https://www.cqu.edu.cn/)

**A LaTeX thesis template for Chongqing University (CQU)**

[📥 Download Template](https://github.com/Miraj-Rahman-AI/CQU-Thesis-LaTeX-Template/archive/refs/heads/main.zip) |
[🌿 Overleaf](#online-compilation--overleaf) |
[💻 TeXstudio](#local-compilation--texstudio) |
[📖 License](#license-and-attribution)

</div>

---

## Overview

This repository provides a LaTeX thesis template for students at
Chongqing University (CQU), designed to simplify academic writing,
document formatting, and bibliography management.

The template can be customized for individual research and thesis
preparation using online or local LaTeX environments.

> [!NOTE]
> This is an independently maintained template. Please verify the
> latest formatting requirements provided by Chongqing University
> and your respective college before final submission.

## Getting Started

Download the template as a [ZIP archive](https://github.com/Miraj-Rahman-AI/CQU-Thesis-LaTeX-Template/archive/refs/heads/main.zip)
or clone the repository using Git.

```bash
git clone https://github.com/Miraj-Rahman-AI/CQU-Thesis-LaTeX-Template.git
cd CQU-Thesis-LaTeX-Template
```

## Online Compilation — Overleaf

[![Open Overleaf](https://img.shields.io/badge/Open-Overleaf-47A141?style=for-the-badge&logo=overleaf&logoColor=white)](https://www.overleaf.com/)

1. Download the template as a ZIP archive.
2. Visit [Overleaf](https://www.overleaf.com/).
3. Select **New Project → Upload Project**.
4. Upload the ZIP archive.
5. Set `main.tex` as the main document.
6. Select **XeLaTeX** as the compiler.
7. Click **Recompile**.

Ensure that the main document is located at the project root
and all required fonts and supporting files are available.

## Local Compilation — TeXstudio

### Requirements

| Software | Platform | Download |
|---|---|---|
| TeXstudio | Windows, macOS, Linux | [Download](https://www.texstudio.org/) |
| TeX Live | Windows, macOS, Linux | [Download](https://www.tug.org/texlive/) |
| MacTeX | macOS | [Download](https://www.tug.org/mactex/) |
| MiKTeX | Windows, macOS, Linux | [Download](https://miktex.org/) |

Install TeXstudio and one compatible LaTeX distribution.

### Compilation Instructions

1. Extract the downloaded template.
2. Open `main.tex` in TeXstudio.
3. Set **XeLaTeX** as the default compiler.
4. Configure BibTeX or Biber according to the bibliography settings.
5. Run **Build & View**.

## Command-Line Compilation

For automatic compilation, run the following command from the
project root.

```bash
latexmk -xelatex main.tex
```

To remove temporary compilation files while retaining the PDF:

```bash
latexmk -c main.tex
```

## Customization

Update the relevant source files with your own thesis information.

- Thesis title in Chinese and English
- Student name and student ID
- Supervisor information
- College, major, and degree information
- Abstract and keywords
- Chapters and research content
- Figures, tables, and equations
- Bibliographic references
- Acknowledgments and appendices

Preserve the template's formatting settings unless changes are
required by your university or college.

## Troubleshooting

| Issue | Recommended Solution |
|---|---|
| Chinese characters are missing | Check the compiler and required Chinese fonts. |
| Font not found | Install the required fonts or configure available alternatives. |
| Undefined citations | Run the appropriate bibliography tool and recompile. |
| Missing figures | Verify file paths and filename capitalization. |
| Incorrect cross-references | Compile the document again. |
| Missing LaTeX packages | Update your LaTeX distribution. |
| Overleaf compilation errors | Verify the main document and compiler settings. |

## Useful Resources

- [Chongqing University](https://www.cqu.edu.cn/)
- [Chongqing University Graduate School](https://graduate.cqu.edu.cn/)
- [LaTeX Documentation](https://www.latex-project.org/help/documentation/)
- [Overleaf Documentation](https://docs.overleaf.com/)
- [TeXstudio](https://www.texstudio.org/)

## License and Attribution

Copyright © 2026 Mahabubur Rahman Miraj.

This project is licensed under the [Apache License 2.0](./LICENSE).

You are free to use, modify, and redistribute this template
for academic, personal, and commercial purposes under the
terms of the license.

When redistributing this template or its modified versions:

- Retain applicable copyright and attribution notices.
- Include a copy of the Apache License 2.0.
- Clearly indicate modifications in changed files.
- Preserve applicable attribution from the NOTICE file.

Please acknowledge the original repository when sharing
this template publicly.

Students may use this template to prepare and submit their
own theses without including my name in their thesis.

**Maintainer:** [Mahabubur Rahman Miraj](https://github.com/Miraj-Rahman-AI)

**Original Repository:** [CQU-Thesis-LaTeX-Template](https://github.com/Miraj-Rahman-AI/CQU-Thesis-LaTeX-Template)

Third-party resources remain subject to their respective licenses.

---

<div align="center">

**Chongqing University · 重庆大学**

LaTeX · XeLaTeX · Overleaf · TeXstudio

⭐ If you find this template helpful, please consider starring the repository.

</div>
