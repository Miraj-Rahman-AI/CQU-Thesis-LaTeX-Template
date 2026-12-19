<div align="center">

# 学位论文封面及授权声明页

### Thesis Cover & Authorization Pages

[![Microsoft Word](https://img.shields.io/badge/Microsoft_Word-Editable-2B579A?style=flat-square)](https://www.microsoft.com/microsoft-365/word)
[![PDF](https://img.shields.io/badge/PDF-Supported-red?style=flat-square)](./cover.pdf)
[![LaTeX](https://img.shields.io/badge/LaTeX-008080?style=flat-square&logo=latex&logoColor=white)](https://www.latex-project.org/)
[![Overleaf](https://img.shields.io/badge/Overleaf-47A141?style=flat-square&logo=overleaf&logoColor=white)](https://www.overleaf.com/)

[English](./README.md) | **简体中文**

[← 返回项目主页](../README_CN.md)

</div>

---

## 功能简介

本文件夹提供重庆大学学位论文前三页的可编辑 Microsoft Word 模板
及对应的 PDF 文件。

在撰写自己的学位论文时，我使用 Microsoft Word 制作了中英文封面、
学位论文独创性声明及使用授权书，填写个人及学术信息后，
将其导出为 PDF 文件，并直接导入 LaTeX 论文中。

采用这种方式，学生可以直接通过 Microsoft Word 修改封面及授权声明内容，
无需调整复杂的 LaTeX 封面排版代码。

## 文件说明

| 文件 | 功能说明 | 格式 |
|---|---|---|
| [cover.docx](./cover.docx) | 可编辑的中英文封面 | Word |
| [cover.pdf](./cover.pdf) | 中英文封面 | PDF |
| [Authorization_Page.doc](./Authorization_Page.doc) | 可编辑的独创性声明及使用授权书 | Word |
| [Authorization_Page.pdf](./Authorization_Page.pdf) | 独创性声明及使用授权书 | PDF |
| [README.md](./README.md) | 英文使用说明 | Markdown |
| [README_CN.md](./README_CN.md) | 中文使用说明 | Markdown |

## 页面结构

| 页码 | 页面内容 | 源文件 |
|---|---|---|
| 第1页 | 中文封面 | `cover.docx` |
| 第2页 | 英文封面 | `cover.docx` |
| 第3页 | 学位论文独创性声明及使用授权书 | `Authorization_Page.doc` |

## 使用流程

```mermaid
flowchart TD
    A[下载 Word 模板] --> B[填写个人及学术信息]
    B --> C[导出 PDF 文件]
    C --> D[替换 frontmatter 文件夹中的 PDF]
    D --> E[使用 XeLaTeX 编译 main.tex]
    E --> F[生成完整学位论文 PDF]
```

## 第一步：下载可编辑模板

下载以下 Microsoft Word 文档。

- [📥 中英文封面模板](./cover.docx)
- [📥 学位论文独创性声明及使用授权书模板](./Authorization_Page.doc)

使用 Microsoft Word 打开下载的文档。

## 第二步：修改中英文封面

打开 `cover.docx`，将示例信息替换为自己的实际信息。

### 第一页：中文封面

- 中文论文题目
- 学生姓名
- 指导教师姓名及职称
- 学位类别
- 研究方向
- 答辩委员会主席
- 学位授予时间

### 第二页：英文封面

- 英文论文题目
- 学生英文姓名
- 学位信息
- 专业名称
- 指导教师英文姓名及职称
- 学位授予年月

> [!IMPORTANT]
> 除非所在学院另有要求，请尽量保留原有的页面布局、
> 重庆大学校徽、页边距、对齐方式及字体格式。

## 第三步：填写独创性声明及使用授权书

打开 `Authorization_Page.doc`，根据实际情况填写相关信息。

- 学位论文题目
- 学生姓名及学号
- 所属学院及相关信息
- 毕业信息
- 签字日期
- 联系方式（如有要求）
- 学生及导师签名（如有要求）

该文档包含以下两个部分。

1. **学位论文独创性声明**
2. **学位论文使用授权书**

请根据学校及所在学院的最新要求完成签名、
保密信息填写及相关提交手续。

> [!WARNING]
> 请勿将包含真实手写签名、学号、电话号码或其他敏感个人信息的
> 已填写文档上传至公开的 GitHub 仓库。

## 第四步：将 Word 文档转换为 PDF

完成两个 Word 文档的信息填写后，将其分别导出为 PDF 文件。

### Windows 版 Microsoft Word

1. 打开已填写完成的 Word 文档。
2. 选择 **文件 → 另存为** 或 **文件 → 导出**。
3. 将文件格式设置为 **PDF**。
4. 保存文档。

### macOS 版 Microsoft Word

1. 打开已填写完成的 Word 文档。
2. 选择 **文件 → 另存为** 或 **保存副本**。
3. 在文件格式选项中选择 **PDF**。
4. 保存或导出文档。

### PDF 导出设置

| 设置项目 | 要求 |
|---|---|
| 纸张尺寸 | A4（210 × 297 mm） |
| 页面方向 | 纵向 |
| 中英文封面 | 共2页 |
| 独创性声明及授权书 | 共1页 |
| 输出格式 | PDF |
| 额外页码 | 无 |

转换完成后，请使用以下文件名。

| 可编辑 Word 文档 | 导出的 PDF 文档 |
|---|---|
| `cover.docx` | `cover.pdf` |
| `Authorization_Page.doc` | `Authorization_Page.pdf` |

> [!IMPORTANT]
> 请严格保持文件名一致，包括英文字母大小写及下划线。
> 如果修改文件名，则需要同步修改 `main.tex` 中对应的文件路径。

## 第五步：替换 PDF 文件

将新生成的 PDF 文件放入个人论文项目的 `frontmatter` 文件夹中。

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

### Overleaf 用户

1. 打开自己的 Overleaf 学位论文项目。
2. 打开 `frontmatter` 文件夹。
3. 上传新生成的 `cover.pdf`。
4. 上传新生成的 `Authorization_Page.pdf`。
5. 替换原有的 PDF 文件。
6. 重新编译项目。

### TeXstudio 用户

1. 打开本地学位论文项目目录。
2. 打开 `frontmatter` 文件夹。
3. 使用新生成的 PDF 文件替换原有文件。
4. 使用 TeXstudio 打开 `main.tex`。
5. 使用 XeLaTeX 进行编译。

Word 文档仅用于编辑和修改内容，LaTeX 编译时只需要对应的 PDF 文件。

## 第六步：在 LaTeX 中导入 PDF 文件

本模板已在 [`main.tex`](../main.tex) 中完成相关配置。

通过 `pdfpages` 宏包，可以将外部 PDF 文档直接插入 LaTeX 学位论文。

### 加载所需宏包

在 `\begin{document}` 之前的导言区添加以下命令。

```latex
% 导入外部 PDF 文档
\usepackage{pdfpages}
```

### 插入封面及授权声明页

以下代码位于 `\begin{document}` 之后及 `\frontmatter` 之前。

```latex
\begin{document}

% 中文及英文封面
\includepdf[
    pages=-,
    fitpaper=true
]{frontmatter/cover.pdf}

% 学位论文独创性声明及使用授权书
\includepdf[
    pages=-,
    pagecommand={\thispagestyle{empty}}
]{frontmatter/Authorization_Page.pdf}

\frontmatter
```

### 命令说明

| 命令 | 功能说明 |
|---|---|
| `\usepackage{pdfpages}` | 加载外部 PDF 导入宏包 |
| `\includepdf` | 将 PDF 文档插入学位论文 |
| `pages=-` | 导入 PDF 文件中的所有页面 |
| `fitpaper=true` | 根据导入的 PDF 调整输出页面尺寸 |
| `\thispagestyle{empty}` | 隐藏 LaTeX 页眉、页脚及页码 |
| `\frontmatter` | 开始论文前置部分 |

> [!TIP]
> 本模板已完成上述配置，使用者只需替换相应的 PDF 文件并重新编译。
> 请勿重复添加以上代码。

## 第七步：编译并检查论文

使用 XeLaTeX 编译主文档。

如需完整生成参考文献及交叉引用，请按照以下顺序编译。

```text
XeLaTeX → BibTeX → XeLaTeX → XeLaTeX
```

也可以在项目根目录下运行以下命令进行自动编译。

```bash
latexmk main.tex
```

编译完成后，论文前几部分应按照以下顺序排列。

| 顺序 | 内容 |
|---|---|
| 1 | 中文封面 |
| 2 | 英文封面 |
| 3 | 学位论文独创性声明及使用授权书 |
| 4 | 中文摘要 |
| 5 | 英文摘要 |
| 6 | 论文目录 |
| 7 | 插图目录、表格目录及缩略语表（如已启用） |
| 8 | 论文正文章节 |

[📄 查看完整学位论文示例](../main.pdf)

## 常见问题

| 问题 | 解决方法 |
|---|---|
| 封面无法显示 | 检查 PDF 文件名及文件路径。 |
| 仍然显示旧的个人信息 | 替换原有 PDF 文件并重新编译。 |
| 出现多余空白页 | 检查原始 Word 文档中的空白页及分页符。 |
| 转换后封面格式发生变化 | 检查字体、页边距、纸张尺寸及导出设置。 |
| 重庆大学校徽显示模糊 | 使用高清原始校徽及高质量 PDF 导出设置。 |
| 授权声明页无法显示 | 检查 `frontmatter/Authorization_Page.pdf`。 |
| PDF 页面尺寸不一致 | 确保两个文档均使用 A4 纸张尺寸。 |
| 本地正常但 Overleaf 编译失败 | 检查文件名大小写及相对路径。 |

## 最终检查清单

- [ ] 中英文论文题目准确无误。
- [ ] 个人信息及学位信息填写正确。
- [ ] 指导教师信息已核实。
- [ ] 已按要求完成签名及日期填写。
- [ ] 两个 PDF 文件均使用 A4 纸张尺寸。
- [ ] 中英文封面 PDF 共2页。
- [ ] 独创性声明及授权书 PDF 共1页。
- [ ] 未出现多余的空白页。
- [ ] 最终文档符合学校及学院的最新格式要求。

## 联系方式与技术支持

如果您在修改 Word 模板、转换 PDF 文件、导入 LaTeX 封面、
编译论文或使用本模板的过程中遇到任何问题，
欢迎通过以下方式与我联系。

**Mirage Rahman（何善）**

- **GitHub：** [Miraj-Rahman-AI](https://github.com/Miraj-Rahman-AI)
- **电子邮箱：** [miraj.ai.edu.uk@outlook.com](mailto:miraj.ai.edu.uk@outlook.com)
- **微信号：** `MirageRahman-AI`
- **GitHub Issues：** [提交问题](https://github.com/Miraj-Rahman-AI/CQU-Thesis-LaTeX-Template/issues)

反馈问题时，建议提供相关截图、错误信息及编译环境，
以便更快地定位和解决问题。

发送截图或文件前，请先删除或遮挡敏感个人信息。

---

<div align="center">

[← 返回项目主页](../README_CN.md) | [English](./README.md)

**重庆大学 · Chongqing University**

</div>
