# ============================================================================
# Chongqing University Thesis LaTeX Template
# 重庆大学学位论文 LaTeX 模板
#
# File / 文件名称: latexmkrc
# Maintainer / 维护者: Mirage Rahman (何善)
# Email / 电子邮箱: miraj.ai.edu.uk@outlook.com
# WeChat / 微信号: MirageRahman-AI
# GitHub: https://github.com/Miraj-Rahman-AI/CQU-Thesis-LaTeX-Template
#
# Copyright (c) 2026 Mirage Rahman (何善)
# ============================================================================

# Use XeLaTeX for English and Chinese typesetting.
# 使用 XeLaTeX 进行中英文排版。

$pdf_mode = 5;

# Disable DVI and PostScript output.
# 禁用 DVI 和 PostScript 输出。

$dvi_mode = 0;
$postscript_mode = 0;

# Remove additional temporary files during cleanup.
# 清理编译过程中生成的额外临时文件。

$clean_ext = 'aux bbl blg equ glo gls hd idx ilg ind lof lot out log thm toc synctex.gz lofEN lotEN equEN';