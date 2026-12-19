<div align="center">

# 重庆大学学位论文 LaTeX 模板

### Chongqing University Thesis LaTeX Template

[![LaTeX](https://img.shields.io/badge/LaTeX-008080?style=flat-square&logo=latex&logoColor=white)](https://www.latex-project.org/)
[![Overleaf](https://img.shields.io/badge/Overleaf-47A141?style=flat-square&logo=overleaf&logoColor=white)](https://www.overleaf.com/)
[![TeXstudio](https://img.shields.io/badge/TeXstudio-2E6DB4?style=flat-square)](https://www.texstudio.org/)
[![XeLaTeX](https://img.shields.io/badge/Compiler-XeLaTeX-blue?style=flat-square)](https://www.latex-project.org/)
[![BibTeX](https://img.shields.io/badge/Bibliography-BibTeX-orange?style=flat-square)](https://www.bibtex.org/)
[![License](https://img.shields.io/badge/License-Apache%202.0-green?style=flat-square)](./LICENSE)

[English](./README.md) | **简体中文**

适用于重庆大学学生的 LaTeX 学位论文模板，支持中英文学术论文撰写。

[📥 下载模板](https://github.com/Miraj-Rahman-AI/CQU-Thesis-LaTeX-Template/archive/refs/heads/main.zip) |
[📄 PDF 预览](./main.pdf) |
[🌿 Overleaf](#overleaf) |
[💻 TeXstudio](#texstudio) |
[📚 格式规范](./guidelines)

</div>

---

## 项目简介

本项目为重庆大学学生提供 LaTeX 学位论文模板，包含中英文双语源代码注释、
学术论文排版示例以及可编辑的 Microsoft Word 封面文档。

本模板尤其适合使用英文撰写学位论文的国际学生，同时支持中文及中英文混合排版。

> [!IMPORTANT]
> 本模板由个人独立开发与维护，并非重庆大学官方发布版本。
> 提交学位论文前，请务必核实重庆大学研究生院、所在学院及相关学位项目的最新格式要求。

## 模板特点

- 支持中文和英文学位论文撰写。
- 提供中英文双语代码注释及实用示例。
- 提供可编辑的 Microsoft Word 封面及授权声明文档。
- 自动生成论文目录、插图目录及表格目录。
- 支持可选的缩略语表。
- 支持数学公式、算法及伪代码排版。
- 支持学术表格、插图及交叉引用。
- 使用 BibTeX 管理数字编号参考文献。
- 自定义页眉、页脚及页码格式。
- 支持通过 Overleaf 和 TeXstudio 使用 XeLaTeX 编译。
- 提供 `latexmk` 自动编译配置。

## PDF 效果预览

点击下方按钮查看完整的学位论文示例。

[![查看PDF](https://img.shields.io/badge/查看-论文示例PDF-red?style=for-the-badge&logo=adobeacrobatreader)](./main.pdf)

## 项目结构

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

## 快速开始

直接下载 [ZIP 压缩包](https://github.com/Miraj-Rahman-AI/CQU-Thesis-LaTeX-Template/archive/refs/heads/main.zip)，
或使用 Git 克隆本项目。

```bash
git clone https://github.com/Miraj-Rahman-AI/CQU-Thesis-LaTeX-Template.git
cd CQU-Thesis-LaTeX-Template
```

## Overleaf

[![打开Overleaf](https://img.shields.io/badge/打开-Overleaf-47A141?style=for-the-badge&logo=overleaf&logoColor=white)](https://www.overleaf.com/)

1. 下载本项目的 ZIP 压缩包。
2. 访问 [Overleaf](https://www.overleaf.com/)。
3. 选择 **New Project → Upload Project**。
4. 上传下载的 ZIP 压缩包。
5. 将 `main.tex` 设置为主文档。
6. 将编译器设置为 **XeLaTeX**。
7. 点击 **Recompile** 进行编译。

> [!TIP]
> 本模板默认使用 Times New Roman 英文字体。
> 如果编译环境中缺少该字体，请提供具有合法使用授权的字体文件，
> 或根据学校的格式要求设置合适的替代字体。

## TeXstudio

### 环境要求

请安装 TeXstudio 编辑器及一种兼容的 LaTeX 发行版。

| 软件 | 支持平台 | 下载地址 |
|---|---|---|
| TeXstudio | Windows、macOS、Linux | [下载](https://www.texstudio.org/) |
| TeX Live | Windows、macOS、Linux | [下载](https://www.tug.org/texlive/) |
| MacTeX | macOS | [下载](https://www.tug.org/mactex/) |
| MiKTeX | Windows、macOS、Linux | [下载](https://miktex.org/) |

### 编译步骤

1. 解压下载的项目文件。
2. 使用 TeXstudio 打开 `main.tex`。
3. 将默认编译器设置为 **XeLaTeX**。
4. 将参考文献处理工具设置为 **BibTeX**。
5. 按照以下顺序进行编译。

```text
XeLaTeX → BibTeX → XeLaTeX → XeLaTeX
```

### 命令行编译

本项目已提供 `latexmkrc` 自动编译配置文件。

在项目根目录下运行：

```bash
latexmk main.tex
```

清理临时编译文件并保留最终 PDF：

```bash
latexmk -c main.tex
```

## 模板自定义

### 主要文件说明

| 文件或文件夹 | 功能说明 |
|---|---|
| [main.tex](./main.tex) | 主文档及编译配置 |
| [contents/](./contents) | 论文章节及正文内容 |
| [frontmatter/](./frontmatter) | 可编辑封面及授权声明文档 |
| [figures/](./figures) | 图片及科研插图 |
| [ref/refs.bib](./ref/refs.bib) | 参考文献数据库 |
| [guidelines/](./guidelines) | 学校论文格式参考文件 |
| [cquthesis.cls](./cquthesis.cls) | 文档类及页面布局 |
| [cquthesis.cfg](./cquthesis.cfg) | 排版格式及标题设置 |
| [cquthesis.sty](./cquthesis.sty) | 自定义命令及辅助功能 |
| [cqunumerical.bst](./cqunumerical.bst) | 数字编号参考文献样式 |
| [latexmkrc](./latexmkrc) | 自动编译配置 |

### 学位类型设置

本模板在 `main.tex` 中默认设置为专业学位硕士论文。

```latex
\documentclass[
    type=master,
    academic=false,
    printmode=auto,
    bilinguallist=apart
]{cquthesis}
```

| 参数 | 功能说明 |
|---|---|
| `type=bachelor` | 本科学位论文 |
| `type=master` | 硕士学位论文 |
| `type=doctor` | 博士学位论文 |
| `academic=true` | 学术学位 |
| `academic=false` | 专业学位 |

> [!NOTE]
> 修改学位类型后，请同步修改封面文档及 `main.tex` 中的页眉内容。
> 本项目提供的学校格式参考文件标注为学术学位版本，
> 专业学位学生请核实相应的格式要求。

### 封面及授权声明页

本模板使用 Microsoft Word 制作论文前三页，
并将其导出为 PDF 文件后导入 LaTeX。

| 页码 | 内容 | 可编辑文件 |
|---|---|---|
| 第1页 | 中文封面 | [cover.docx](./frontmatter/cover.docx) |
| 第2页 | 英文封面 | [cover.docx](./frontmatter/cover.docx) |
| 第3页 | 独创性声明及使用授权书 | [Authorization_Page.doc](./frontmatter/Authorization_Page.doc) |

1. 打开 [frontmatter](./frontmatter) 文件夹。
2. 使用 Microsoft Word 编辑相应的文档。
3. 将示例信息替换为个人实际信息。
4. 将文档导出为 A4 纸张尺寸的 PDF 文件。
5. 替换以下文件并保持文件名不变。

```text
frontmatter/cover.pdf
frontmatter/Authorization_Page.pdf
```

6. 重新编译 `main.tex`。

更新后的 PDF 页面将自动导入学位论文。

### 可选目录设置

在 `main.tex` 中可以通过以下命令控制各类目录的显示。

```latex
% 插图目录
\showfigurelisttrue

% 表格目录
\showtablelisttrue

% 缩略语表
\showacronymstrue
```

如不需要相应目录，将 `true` 修改为 `false`。

```latex
\showfigurelistfalse
\showtablelistfalse
\showacronymsfalse
```

## 论文章节结构

本模板提供了包含两项研究创新的五章式硕士学位论文示例。

| 章节 | 内容 |
|---|---|
| [第一章](./contents/Chapter_1.tex) | 绪论 |
| [第二章](./contents/Chapter_2.tex) | 相关工作与技术基础 |
| [第三章](./contents/Chapter_3.tex) | 第一项研究创新 |
| [第四章](./contents/Chapter_4.tex) | 第二项研究创新 |
| [第五章](./contents/Chapter_5.tex) | 结论与未来工作 |

第三章和第四章分别展示两项独立的研究创新，
每项研究均包含研究方法、总体框架、数学建模、
算法设计、实验设置及实验结果分析。

> [!NOTE]
> 该章节结构参考重庆大学计算机学院硕士学位论文的写作示例。
> 其他学院及学位项目的学生可根据各自的培养方案和论文要求
> 调整章节数量及内容结构。

模板中的研究内容仅用于演示论文排版。
请将示例内容替换为自己的研究成果及真实实验数据。

## 参考文献管理

请将 BibTeX 格式的参考文献添加至
[`ref/refs.bib`](./ref/refs.bib)。

### 引用单篇文献

```latex
\cite{Ouyang2022InstructGPT}
```

### 引用多篇文献

```latex
\cite{reference1,reference2,reference3}
```

请将示例引用键替换为参考文献数据库中的实际引用键。

本模板使用以下命令生成参考文献。

```latex
\bibliographystyle{cqunumerical}
\bibliography{ref/refs}
```

## 常见问题

| 问题 | 解决方法 |
|---|---|
| 中文字符无法显示 | 使用 XeLaTeX 编译并检查中文字体。 |
| 找不到 Times New Roman | 安装相应字体或配置合适的替代字体。 |
| 参考文献引用未定义 | 运行 BibTeX 后再使用 XeLaTeX 编译两次。 |
| 交叉引用显示 `??` | 检查标签名称并重新编译。 |
| 图片无法显示 | 检查图片路径、扩展名及文件名大小写。 |
| 封面无法显示 | 检查 `frontmatter/` 中的 PDF 文件名。 |
| 插图或表格目录为空 | 检查图表标题及目录开关，并重新编译。 |
| 缺少 LaTeX 宏包 | 使用本地 LaTeX 发行版安装所需宏包。 |

## 相关资源

- [重庆大学](https://www.cqu.edu.cn/)
- [重庆大学研究生院](https://graduate.cqu.edu.cn/)
- [论文格式参考文件](./guidelines)
- [LaTeX 官方文档](https://www.latex-project.org/help/documentation/)
- [Overleaf 官方文档](https://docs.overleaf.com/)
- [TeXstudio](https://www.texstudio.org/)

## 参与贡献

欢迎提交错误报告、排版改进建议、文档更新及代码贡献。

- [提交问题 Issue](https://github.com/Miraj-Rahman-AI/CQU-Thesis-LaTeX-Template/issues)
- [提交 Pull Request](https://github.com/Miraj-Rahman-AI/CQU-Thesis-LaTeX-Template/pulls)

## 作者与维护者

**Mirage Rahman（何善）**

- GitHub：[Miraj-Rahman-AI](https://github.com/Miraj-Rahman-AI)
- 电子邮箱：miraj.ai.edu.uk@outlook.com
- 微信号：`MirageRahman-AI`

## 开源许可

Copyright © 2026 Mirage Rahman（何善）。

本项目的原创贡献采用 [Apache License 2.0](./LICENSE)
开源许可证。

学生可以自由使用和修改本模板来撰写自己的学位论文，
无需在提交的学位论文中注明模板维护者的姓名。

重新分发本模板时，请保留适用的版权声明、许可证及相关署名信息，
并明确标注所做的修改。

第三方组件及学校提供的文档遵循其各自的授权许可及使用条款。

---

<div align="center">

**重庆大学 · Chongqing University**

如果本模板对您有所帮助，欢迎为本项目点亮一颗 ⭐！

</div>
