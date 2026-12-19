<div align="center">

# Chongqing University Thesis LaTeX Template

### 重庆大学学位论文 LaTeX 模板

[![LaTeX](https://img.shields.io/badge/LaTeX-008080?style=flat-square&logo=latex&logoColor=white)](https://www.latex-project.org/)
[![Overleaf](https://img.shields.io/badge/Overleaf-47A141?style=flat-square&logo=overleaf&logoColor=white)](https://www.overleaf.com/)
[![TeXstudio](https://img.shields.io/badge/TeXstudio-2E6DB4?style=flat-square)](https://www.texstudio.org/)
[![XeLaTeX](https://img.shields.io/badge/Compiler-XeLaTeX-blue?style=flat-square)](https://www.latex-project.org/)
[![BibTeX](https://img.shields.io/badge/Bibliography-BibTeX-orange?style=flat-square)](https://www.bibtex.org/)
[![License](https://img.shields.io/badge/License-Apache%202.0-green?style=flat-square)](./LICENSE)

**English** | [简体中文](./README_CN.md)

A customizable LaTeX thesis template for Chongqing University (CQU),
supporting English and Chinese academic writing.

[📥 Download Template](https://github.com/Miraj-Rahman-AI/CQU-Thesis-LaTeX-Template/archive/refs/heads/main.zip) |
[📄 PDF Preview](./main.pdf) |
[🌿 Overleaf](#overleaf) |
[💻 TeXstudio](#texstudio) |
[📚 Guidelines](./guidelines)

</div>

---

## Overview

This repository provides a LaTeX thesis template for students at
Chongqing University, with bilingual source code comments, practical
academic examples, and editable Microsoft Word cover documents.

The template is particularly designed to help international students
prepare English-language theses while supporting Chinese academic content.

> [!IMPORTANT]
> This is an independently maintained template. Please verify the latest
> formatting requirements of Chongqing University, your college, and your
> degree program before submitting your thesis.

## Features

- English and Chinese academic writing support.
- Bilingual source code comments and practical examples.
- Editable Microsoft Word cover and authorization documents.
- Automatic table of contents, list of figures, and list of tables.
- Optional list of abbreviations.
- Mathematical equations, algorithms, and pseudocode.
- Academic tables, figures, and cross-references.
- Numerical bibliography management using BibTeX.
- Custom headers, footers, and page numbering.
- XeLaTeX compilation with Overleaf and TeXstudio.
- Automatic compilation configuration using `latexmk`.

## PDF Preview

Click below to preview the complete example thesis.

[![View PDF](https://img.shields.io/badge/View-Example%20Thesis%20PDF-red?style=for-the-badge&logo=adobeacrobatreader)](./main.pdf)

## Project Structure

```text
CQU-Thesis-LaTeX-Template/
├── contents/
│   ├── abstract.tex
│   ├── denotation.tex
│   ├── Chapter_1.tex
│   ├── Chapter_2.tex
│   ├── Chapter_3.tex
│   ├── Chapter_4.tex
│   ├── Chapter_5.tex
│   ├── Acknowledgments.tex
│   └── appendix.tex
├── figures/
├── frontmatter/
│   ├── cover.docx
│   ├── cover.pdf
│   ├── Authorization_Page.doc
│   ├── Authorization_Page.pdf
│   ├── README.md
│   └── README_CN.md
├── guidelines/
├── ref/
│   └── refs.bib
├── main.tex
├── main.pdf
├── cquthesis.cls
├── cquthesis.cfg
├── cquthesis.sty
├── cqunumerical.bst
├── latexmkrc
├── README.md
├── README_CN.md
└── LICENSE
```

## Getting Started

Download the [ZIP archive](https://github.com/Miraj-Rahman-AI/CQU-Thesis-LaTeX-Template/archive/refs/heads/main.zip)
or clone the repository.

```bash
git clone https://github.com/Miraj-Rahman-AI/CQU-Thesis-LaTeX-Template.git
cd CQU-Thesis-LaTeX-Template
```

## Overleaf

[![Open Overleaf](https://img.shields.io/badge/Open-Overleaf-47A141?style=for-the-badge&logo=overleaf&logoColor=white)](https://www.overleaf.com/)

1. Download the repository as a ZIP archive.
2. Visit [Overleaf](https://www.overleaf.com/).
3. Select **New Project → Upload Project**.
4. Upload the ZIP archive.
5. Set `main.tex` as the main document.
6. Select **XeLaTeX** as the compiler.
7. Click **Recompile**.

> [!TIP]
> The template uses Times New Roman by default. If the font is unavailable,
> provide an appropriately licensed font or configure a suitable alternative
> permitted by your university.

## TeXstudio

### Requirements

Install TeXstudio and one compatible LaTeX distribution.

| Software | Platform | Download |
|---|---|---|
| TeXstudio | Windows, macOS, Linux | [Download](https://www.texstudio.org/) |
| TeX Live | Windows, macOS, Linux | [Download](https://www.tug.org/texlive/) |
| MacTeX | macOS | [Download](https://www.tug.org/mactex/) |
| MiKTeX | Windows, macOS, Linux | [Download](https://miktex.org/) |

### Compilation

1. Extract the downloaded project.
2. Open `main.tex` in TeXstudio.
3. Set **XeLaTeX** as the default compiler.
4. Set **BibTeX** as the bibliography processor.
5. Compile using the following sequence.

```text
XeLaTeX → BibTeX → XeLaTeX → XeLaTeX
```

### Command-Line Compilation

The repository includes a `latexmkrc` configuration file.

```bash
latexmk main.tex
```

To clean temporary compilation files while retaining the PDF:

```bash
latexmk -c main.tex
```

## Customization

### Main Files

| File or Folder | Purpose |
|---|---|
| [main.tex](./main.tex) | Main document and compilation settings |
| [contents/](./contents) | Thesis chapters and academic content |
| [frontmatter/](./frontmatter) | Editable cover and authorization documents |
| [figures/](./figures) | Figures and illustrations |
| [ref/refs.bib](./ref/refs.bib) | Bibliography database |
| [guidelines/](./guidelines) | University formatting reference documents |
| [cquthesis.cls](./cquthesis.cls) | Document class and page layout |
| [cquthesis.cfg](./cquthesis.cfg) | Formatting and heading configurations |
| [cquthesis.sty](./cquthesis.sty) | Additional commands and utilities |
| [cqunumerical.bst](./cqunumerical.bst) | Numerical bibliography style |
| [latexmkrc](./latexmkrc) | Automatic compilation configuration |

### Degree Configuration

The default configuration in `main.tex` is designed for a
professional master's thesis.

```latex
\documentclass[
    type=master,
    academic=false,
    printmode=auto,
    bilinguallist=apart
]{cquthesis}
```

| Option | Description |
|---|---|
| `type=bachelor` | Bachelor's thesis |
| `type=master` | Master's thesis |
| `type=doctor` | Doctoral dissertation |
| `academic=true` | Academic degree |
| `academic=false` | Professional degree |

> [!NOTE]
> When changing the degree type, also update the cover documents
> and running headers in `main.tex` accordingly. The included
> university guidelines are labeled for academic degrees.

### Cover and Authorization Pages

The first three pages are prepared using Microsoft Word and imported
into LaTeX as PDF documents.

| Page | Description | Editable File |
|---|---|---|
| 1 | Chinese cover | [cover.docx](./frontmatter/cover.docx) |
| 2 | English cover | [cover.docx](./frontmatter/cover.docx) |
| 3 | Originality declaration and authorization | [Authorization_Page.doc](./frontmatter/Authorization_Page.doc) |

1. Open the [frontmatter](./frontmatter) folder.
2. Edit the corresponding Word documents.
3. Replace the example information with your own details.
4. Export the documents as A4-size PDF files.
5. Replace the following files without changing their names.

```text
frontmatter/cover.pdf
frontmatter/Authorization_Page.pdf
```

6. Recompile `main.tex`.

The updated PDF pages will be included automatically.

### Optional Lists

The following switches are available in `main.tex`.

```latex
% List of Figures
\showfigurelisttrue

% List of Tables
\showtablelisttrue

% List of Abbreviations
\showacronymstrue
```

Replace `true` with `false` to disable the corresponding list.

```latex
\showfigurelistfalse
\showtablelistfalse
\showacronymsfalse
```

## Thesis Chapter Structure

The included example follows a five-chapter master's thesis structure
with two separate research innovations.

| Chapter | Content |
|---|---|
| [Chapter 1](./contents/Chapter_1.tex) | Introduction |
| [Chapter 2](./contents/Chapter_2.tex) | Related Work and Technical Foundations |
| [Chapter 3](./contents/Chapter_3.tex) | First Research Innovation |
| [Chapter 4](./contents/Chapter_4.tex) | Second Research Innovation |
| [Chapter 5](./contents/Chapter_5.tex) | Conclusions and Future Work |

Chapters 3 and 4 demonstrate how to present two independent research
contributions, each with its own methodology, framework, mathematical
formulation, algorithms, experiments, and results.

> [!NOTE]
> This structure is based on a master's thesis example from the
> College of Computer Science. Students from other colleges and
> degree programs may modify the chapter structure according to
> their respective requirements.

All research examples are provided for formatting demonstrations.
Replace them with your own research content and verified results.

## Bibliography Management

Add your BibTeX references to [`ref/refs.bib`](./ref/refs.bib).

### Single Citation

```latex
\cite{Ouyang2022InstructGPT}
```

### Multiple Citations

```latex
\cite{reference1,reference2,reference3}
```

Replace the example citation keys with existing entries from your
BibTeX database.

The bibliography is generated using:

```latex
\bibliographystyle{cqunumerical}
\bibliography{ref/refs}
```

## Troubleshooting

| Problem | Solution |
|---|---|
| Chinese characters are missing | Use XeLaTeX and check Chinese font availability. |
| Times New Roman is unavailable | Install the font or configure an appropriate alternative. |
| Undefined citations | Run BibTeX and recompile twice with XeLaTeX. |
| References display `??` | Recompile the document and check label names. |
| Figures are missing | Check file paths, extensions, and capitalization. |
| Cover pages are missing | Verify the PDF filenames inside `frontmatter/`. |
| Figure or table lists are empty | Check captions, enable the corresponding switches, and recompile. |
| Missing LaTeX packages | Install the required packages through your LaTeX distribution. |

## Useful Resources

- [Chongqing University](https://www.cqu.edu.cn/)
- [Chongqing University Graduate School](https://graduate.cqu.edu.cn/)
- [University Formatting Guidelines](./guidelines)
- [LaTeX Documentation](https://www.latex-project.org/help/documentation/)
- [Overleaf Documentation](https://docs.overleaf.com/)
- [TeXstudio](https://www.texstudio.org/)

## Contributions

Bug reports, formatting improvements, documentation updates,
and suggestions are welcome.

- [Report an Issue](https://github.com/Miraj-Rahman-AI/CQU-Thesis-LaTeX-Template/issues)
- [Submit a Pull Request](https://github.com/Miraj-Rahman-AI/CQU-Thesis-LaTeX-Template/pulls)

## Author & Maintainer

**Mirage Rahman (何善)**

- GitHub: [Miraj-Rahman-AI](https://github.com/Miraj-Rahman-AI)
- Email: miraj.ai.edu.uk@outlook.com
- WeChat: `MirageRahman-AI`

## License

Copyright © 2026 Mirage Rahman (何善).

Original contributions to this repository are distributed under
the [Apache License 2.0](./LICENSE).

Students are welcome to use and customize this template for their
own academic theses without including the template maintainer's
name in their submitted thesis.

When redistributing the template, please retain applicable copyright,
license, and attribution notices and identify your modifications.

Third-party components and university documents remain subject to
their respective licenses and terms.

---

<div align="center">

**Chongqing University · 重庆大学**

If you find this template useful, please consider giving the repository a ⭐.

</div>
