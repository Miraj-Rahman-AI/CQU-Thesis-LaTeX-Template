<div align="center">

# Thesis Cover & Authorization Pages

### 学位论文封面及授权声明页

[![Microsoft Word](https://img.shields.io/badge/Microsoft_Word-Editable-2B579A?style=flat-square)](https://www.microsoft.com/microsoft-365/word)
[![PDF](https://img.shields.io/badge/PDF-Supported-red?style=flat-square)](./cover.pdf)
[![LaTeX](https://img.shields.io/badge/LaTeX-008080?style=flat-square&logo=latex&logoColor=white)](https://www.latex-project.org/)
[![Overleaf](https://img.shields.io/badge/Overleaf-47A141?style=flat-square&logo=overleaf&logoColor=white)](https://www.overleaf.com/)

**English** | [简体中文](./README_CN.md)

[← Back to Main Repository](../README.md)

</div>

---

## Overview

This folder contains editable Microsoft Word templates and corresponding
PDF documents for the first three pages of a Chongqing University thesis.

I prepared these pages using Microsoft Word, filled in my personal and
academic information, exported the completed documents as PDF files,
and included them directly in my LaTeX thesis.

This approach allows students to customize their cover pages and
authorization documents without modifying complicated LaTeX formatting
commands.

## Files

| File | Description | Format |
|---|---|---|
| [cover.docx](./cover.docx) | Editable Chinese and English cover pages | Word |
| [cover.pdf](./cover.pdf) | Chinese and English cover pages | PDF |
| [Authorization_Page.doc](./Authorization_Page.doc) | Editable originality declaration and authorization statement | Word |
| [Authorization_Page.pdf](./Authorization_Page.pdf) | Originality declaration and authorization statement | PDF |
| [README.md](./README.md) | English instructions | Markdown |
| [README_CN.md](./README_CN.md) | Chinese instructions | Markdown |

## Page Structure

| Page | Content | Source File |
|---|---|---|
| 1 | Chinese Thesis Cover | `cover.docx` |
| 2 | English Thesis Cover | `cover.docx` |
| 3 | Originality Declaration and Authorization Statement | `Authorization_Page.doc` |

## Workflow

```mermaid
flowchart TD
    A[Download Word Templates] --> B[Edit Personal and Academic Information]
    B --> C[Export Documents as PDF]
    C --> D[Replace PDFs in frontmatter Folder]
    D --> E[Compile main.tex with XeLaTeX]
    E --> F[Complete Thesis PDF]
```

## Step 1. Download the Editable Templates

Download the following Microsoft Word documents.

- [📥 Chinese and English Cover Template](./cover.docx)
- [📥 Authorization Page Template](./Authorization_Page.doc)

Open the downloaded documents using Microsoft Word.

## Step 2. Customize the Cover Pages

Open `cover.docx` and replace the example information with your own
personal and academic details.

### Chinese Cover — Page 1

- Chinese thesis title
- Student name
- Supervisor's name and academic title
- Degree category
- Research direction
- Thesis defense committee chair
- Degree conferral date

### English Cover — Page 2

- English thesis title
- Student name
- Degree information
- Major or specialization
- Supervisor's name and academic title
- Month and year

> [!IMPORTANT]
> Preserve the original page layout, university logo, margins,
> alignment, and font formatting unless your college requires changes.

## Step 3. Complete the Authorization Page

Open `Authorization_Page.doc` and complete the required information.

- Thesis title
- Student name and student ID
- College and department
- Graduation information
- Signature dates
- Contact information, where required
- Student and supervisor signatures, where required

This document contains two sections.

1. **学位论文独创性声明** — Declaration of Originality
2. **学位论文使用授权书** — Thesis Authorization Statement

Follow the latest university requirements regarding signatures,
confidentiality, and submission procedures.

> [!WARNING]
> Never upload completed documents containing handwritten signatures,
> student IDs, telephone numbers, or other private information to a
> public GitHub repository.

## Step 4. Convert Word Documents into PDF

After completing both Word documents, export them as PDF files.

### Microsoft Word on Windows

1. Open the completed Word document.
2. Select **File → Save As** or **File → Export**.
3. Select **PDF** as the output format.
4. Save the document.

### Microsoft Word on macOS

1. Open the completed Word document.
2. Select **File → Save As** or **Save a Copy**.
3. Select **PDF** from the file format options.
4. Save or export the document.

### Required PDF Settings

| Setting | Requirement |
|---|---|
| Paper size | A4 (210 × 297 mm) |
| Orientation | Portrait |
| Cover document | 2 pages |
| Authorization document | 1 page |
| Output format | PDF |
| Additional page numbers | None |

Use the following filenames after conversion.

| Editable Word Document | Exported PDF Document |
|---|---|
| `cover.docx` | `cover.pdf` |
| `Authorization_Page.doc` | `Authorization_Page.pdf` |

> [!IMPORTANT]
> Keep the filenames exactly as shown, including capitalization
> and underscores. Changing the filenames requires updating
> the corresponding paths in `main.tex`.

## Step 5. Replace the PDF Files

Place the newly exported PDF documents inside the `frontmatter`
folder of your own thesis project.

```text
CQU-Thesis-LaTeX-Template/
├── frontmatter/
│   ├── cover.docx
│   ├── cover.pdf
│   ├── Authorization_Page.doc
│   ├── Authorization_Page.pdf
│   ├── README.md
│   └── README_CN.md
├── contents/
├── figures/
├── ref/
└── main.tex
```

### Overleaf Users

1. Open your thesis project in Overleaf.
2. Open the `frontmatter` folder.
3. Upload your newly exported `cover.pdf`.
4. Upload your newly exported `Authorization_Page.pdf`.
5. Replace the existing PDF files.
6. Recompile the project.

### TeXstudio Users

1. Open your local thesis project directory.
2. Open the `frontmatter` folder.
3. Replace the existing PDF files with your updated documents.
4. Open `main.tex` in TeXstudio.
5. Compile using XeLaTeX.

The editable Word documents are provided for customization.
LaTeX only requires the corresponding PDF files for compilation.

## Step 6. Include the PDF Documents in LaTeX

The required configuration is already included in
[`main.tex`](../main.tex).

The `pdfpages` package imports external PDF documents into
the LaTeX thesis.

### Required Package

Add the following command in the preamble, before `\begin{document}`.

```latex
% Import external PDF documents.
\usepackage{pdfpages}
```

### Include the Cover and Authorization Pages

The following code is placed immediately after `\begin{document}`
and before `\frontmatter`.

```latex
\begin{document}

% Chinese and English cover pages.
\includepdf[
    pages=-,
    fitpaper=true
]{frontmatter/cover.pdf}

% Originality declaration and authorization page.
\includepdf[
    pages=-,
    pagecommand={\thispagestyle{empty}}
]{frontmatter/Authorization_Page.pdf}

\frontmatter
```

### Explanation of Commands

| Command | Purpose |
|---|---|
| `\usepackage{pdfpages}` | Enables external PDF import |
| `\includepdf` | Inserts a PDF document into the thesis |
| `pages=-` | Imports all pages from the PDF |
| `fitpaper=true` | Adjusts the output page size to match the imported PDF |
| `\thispagestyle{empty}` | Hides LaTeX headers, footers, and page numbers |
| `\frontmatter` | Starts the preliminary thesis sections |

> [!TIP]
> These commands are already configured in the template.
> You only need to replace the PDF files and recompile.
> Do not insert the same commands a second time.

## Step 7. Compile and Verify

Compile the main document using XeLaTeX.

For a complete compilation with bibliography and cross-references:

```text
XeLaTeX → BibTeX → XeLaTeX → XeLaTeX
```

Alternatively, run the following command from the project root:

```bash
latexmk main.tex
```

The beginning of your compiled thesis should follow this order.

| Order | Content |
|---|---|
| 1 | Chinese Cover |
| 2 | English Cover |
| 3 | Originality Declaration and Authorization |
| 4 | Chinese Abstract |
| 5 | English Abstract |
| 6 | Table of Contents |
| 7 | List of Figures, Tables, and Abbreviations, if enabled |
| 8 | Main Thesis Chapters |

[📄 View Complete Example Thesis](../main.pdf)

## Troubleshooting

| Problem | Solution |
|---|---|
| Cover pages are missing | Verify the PDF filenames and directory paths. |
| Old information is still displayed | Replace the existing PDFs and recompile. |
| An unexpected blank page appears | Check the original Word documents for extra pages or page breaks. |
| Cover formatting changes after conversion | Check fonts, margins, paper size, and Word export settings. |
| University logo appears blurry | Use a high-resolution original logo and high-quality PDF export. |
| Authorization page is missing | Verify `frontmatter/Authorization_Page.pdf`. |
| PDF pages have different sizes | Export both documents using A4 paper size. |
| File works locally but fails on Overleaf | Check filename capitalization and relative paths. |

## Final Checklist

- [ ] Chinese and English thesis titles are correct.
- [ ] Personal and academic information is accurate.
- [ ] Supervisor information has been verified.
- [ ] Required signatures and dates are completed.
- [ ] Both PDF documents use A4 paper size.
- [ ] The cover PDF contains exactly two pages.
- [ ] The authorization PDF contains exactly one page.
- [ ] No unintended blank pages appear.
- [ ] The final document follows the latest university requirements.

## Contact & Support

If you experience difficulties editing the Word templates,
converting documents into PDF, importing PDF pages into LaTeX,
or compiling your thesis, feel free to contact me.

**Mirage Rahman (何善)**

- **GitHub:** [Miraj-Rahman-AI](https://github.com/Miraj-Rahman-AI)
- **Email:** [miraj.ai.edu.uk@outlook.com](mailto:miraj.ai.edu.uk@outlook.com)
- **WeChat:** `MirageRahman-AI`
- **GitHub Issues:** [Report a Problem](https://github.com/Miraj-Rahman-AI/CQU-Thesis-LaTeX-Template/issues)

When reporting an issue, please include a screenshot, error message,
and your compilation environment. Remove any sensitive personal
information before sharing.

---

<div align="center">

[← Back to Main Repository](../README.md) | [简体中文](./README_CN.md)

**Chongqing University · 重庆大学**

</div>
