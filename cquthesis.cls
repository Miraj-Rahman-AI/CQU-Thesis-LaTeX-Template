% ============================================================================
% Chongqing University Thesis LaTeX Template
% 重庆大学学位论文 LaTeX 模板
% ============================================================================
%
% File / 文件名称
% cquthesis.cls
%
% Project / 项目名称
% CQU-Thesis-LaTeX-Template
%
% Developer and Maintainer / 二次开发与维护
% Mirage Rahman (何善)
%
% Email / 电子邮箱
% miraj.ai.edu.uk@outlook.com
%
% WeChat / 微信号
% MirageRahman-AI
%
% GitHub Repository / GitHub 项目仓库
% https://github.com/Miraj-Rahman-AI/CQU-Thesis-LaTeX-Template
%
% Copyright (c) 2026 Mirage Rahman (何善)
% 版权所有 (c) 2026 Mirage Rahman (何善)
%
% This copyright applies to the original contributions,
% modifications, documentation, and examples developed
% by Mirage Rahman.
%
% 以上版权适用于 Mirage Rahman（何善）独立完成的原创内容、
% 模板修改、使用说明及示例内容。
%
%
% ============================================================================
% 1. Document Class Identification
% 1. 文档类基本信息
% ============================================================================
%
% Define the minimum LaTeX version and identify this class.
% 定义最低 LaTeX 版本要求及当前文档类信息。
% ============================================================================

\NeedsTeXFormat{LaTeX2e}[2020/10/01]

\ProvidesClass{cquthesis}
[2026/12/19 v1.20-modified CQU Thesis Template by Mirage Rahman]

\hyphenation{Cqu-Thesis}

\newcommand{\cquthesis}{\textsc{CquThesis}}

\def\version{1.20-modified}


% ============================================================================
% 2. Document Class Options
% 2. 文档类选项
% ============================================================================
%
% Class options are normally configured in main.tex.
% 文档类选项通常在 main.tex 中进行配置。
%
% Example / 示例
%
% \documentclass[
%     type=master,
%     printmode=auto,
%     bilinguallist=apart
% ]{cquthesis}
%
% Supported degree types / 支持的学位类型
%
% bachelor = Bachelor's thesis / 本科学位论文
% master   = Master's thesis   / 硕士学位论文
% doctor   = Doctoral thesis   / 博士学位论文
% ============================================================================

\RequirePackage{kvoptions}
\RequirePackage{etoolbox}

\SetupKeyvalOptions{
	family=cqu,
	prefix=cqu@,
	setkeys=\kvsetkeys
}


% ----------------------------------------------------------------------------
% 2.1 Degree Type
% 2.1 学位类型
% ----------------------------------------------------------------------------

\newif\ifcqu@bachelor
\newif\ifcqu@master
\newif\ifcqu@doctor

\cqu@bachelorfalse
\cqu@masterfalse
\cqu@doctorfalse

\define@key{cqu}{type}{%
	\cqu@bachelorfalse
	\cqu@masterfalse
	\cqu@doctorfalse
	\ifstrequal{#1}{bachelor}
	{\cqu@bachelortrue}
	{%
		\ifstrequal{#1}{master}
		{\cqu@mastertrue}
		{%
			\ifstrequal{#1}{doctor}
			{\cqu@doctortrue}
			{%
				\ClassError{cquthesis}
				{Invalid degree type '#1'}
				{Use bachelor, master, or doctor.}%
			}%
		}%
	}%
}


% ----------------------------------------------------------------------------
% 2.2 General Formatting Options
% 2.2 通用格式选项
% ----------------------------------------------------------------------------
%
% liberalformat
% Alternative chapter and section numbering.
% 可选的章节编号格式。
%
% academic
% Academic degree or professional degree.
% 学术学位或专业学位。
%
% openany
% Allow chapters to begin on any page.
% 允许章节从任意页面开始。
%
% openright
% Start chapters on right-hand pages.
% 章节从右侧页面开始。
%
% blankleft
% Hide headers and footers on automatically inserted blank pages.
% 隐藏自动生成空白页的页眉及页脚。
%
% blindtrail
% Hide content explicitly marked for anonymous review.
% 隐藏使用匿名评审命令标记的内容。
% ----------------------------------------------------------------------------

\DeclareBoolOption[false]{liberalformat}

\DeclareBoolOption[true]{academic}

% Original spelling retained for backward compatibility.
% 保留原始拼写以兼容旧版模板。

\DeclareComplementaryOption{proffesionalmaster}{academic}

\DeclareComplementaryOption{professionalmaster}{academic}

\DeclareBoolOption[false]{openany}

\DeclareComplementaryOption{openright}{openany}

\DeclareBoolOption[false]{blankleft}

\DeclareBoolOption[false]{abstractopenright}

\DeclareBoolOption[false]{blindtrail}

\DeclareBoolOption[false]{secret}

\DeclareBoolOption[false]{seriftoc}

\DeclareBoolOption[false]{continuoustoc}


% ----------------------------------------------------------------------------
% 2.3 Printing Mode
% 2.3 打印模式
% ----------------------------------------------------------------------------
%
% oneside = Single-sided printing / 单面打印
% twoside = Double-sided printing / 双面打印
% auto    = Automatic selection   / 自动选择
%
% Automatic selection follows the page-count thresholds
% inherited from the original template.
%
% 自动选择模式沿用原始模板中的页数判断规则。
% ----------------------------------------------------------------------------

\newif\if@onesideprint
\newif\if@twosideprint
\newif\if@autoprint

\@onesideprintfalse
\@twosideprintfalse
\@autoprinttrue

\define@key{cqu}{printmode}{%
	\@onesideprintfalse
	\@twosideprintfalse
	\@autoprintfalse
	\ifstrequal{#1}{oneside}
	{\@onesideprinttrue}
	{%
		\ifstrequal{#1}{twoside}
		{\@twosideprinttrue}
		{%
			\ifstrequal{#1}{auto}
			{\@autoprinttrue}
			{%
				\ClassWarning{cquthesis}
				{Invalid print mode. Using auto}%
				\@autoprinttrue
			}%
		}%
	}%
}


% ----------------------------------------------------------------------------
% 2.4 Bilingual List Options
% 2.4 双语目录选项
% ----------------------------------------------------------------------------
%
% off
% Include only the primary caption in the standard list.
% 标准目录仅显示主要标题。
%
% combined
% Include bilingual captions in the same list.
% 在同一目录中显示双语标题。
%
% apart
% Generate separate lists for bilingual captions.
% 为双语标题分别生成独立目录。
%
% These options apply to bilingual captions created using
% the bicaption package.
%
% 以上选项适用于使用 bicaption 宏包创建的双语标题。
% ----------------------------------------------------------------------------

\newif\if@bioff
\newif\if@bicombined
\newif\if@biapart

\@biofftrue
\@bicombinedfalse
\@biapartfalse

\define@key{cqu}{bilinguallist}{%
	\@biofffalse
	\@bicombinedfalse
	\@biapartfalse
	\ifstrequal{#1}{off}
	{\@biofftrue}
	{%
		\ifstrequal{#1}{combined}
		{\@bicombinedtrue}
		{%
			\ifstrequal{#1}{apart}
			{\@biaparttrue}
			{%
				\ClassWarning{cquthesis}
				{Invalid bilingual list mode. Using off}%
				\@biofftrue
			}%
		}%
	}%
}


% ----------------------------------------------------------------------------
% 2.5 Process Document Class Options
% 2.5 处理文档类选项
% ----------------------------------------------------------------------------
%
% AutoFakeBold is already enabled by this document class.
% 本文档类已默认启用 AutoFakeBold。
%
% The alternative spelling below supports older main.tex files.
% 以下兼容选项用于支持旧版 main.tex 文件。
% ----------------------------------------------------------------------------

\DeclareVoidOption{AutoFakeBold}{}

\DeclareVoidOption{AUtoFakeBold}{}

\DeclareDefaultOption{%
	\PassOptionsToClass{\CurrentOption}{ctexbook}%
}

\ProcessKeyvalOptions*


% Require an explicitly selected degree type.
% 必须明确指定学位类型。

\ifcqu@bachelor
\else
\ifcqu@master
\else
\ifcqu@doctor
\else
\ClassError{cquthesis}
{A degree type must be specified}
{Use type=bachelor, type=master, or type=doctor.}
\fi
\fi
\fi


% ============================================================================
% 3. English and Chinese Typesetting
% 3. 中英文双语排版
% ============================================================================
%
% The ctexbook document class provides Chinese typesetting
% and supports mixed English and Chinese academic writing.
%
% ctexbook 文档类提供中文排版功能，
% 支持中英文混合学术论文写作。
%
% UTF8         = Unicode character encoding / Unicode 字符编码
% a4paper      = A4 paper size / A4 纸张尺寸
% zihao=-4     = Small fourth Chinese font size / 中文小四号字体
% scheme=plain = Plain naming scheme / 普通标题命名方案
% linespread   = Line spacing factor / 行距系数
% AutoFakeBold = Simulated Chinese bold font / 中文自动伪粗体
%
% English fonts can be configured separately in main.tex.
% 英文字体可在 main.tex 中单独设置。
% ============================================================================

\ifcqu@openany

\LoadClass[
openany,
a4paper,
oneside,
UTF8,
zihao=-4,
scheme=plain,
linespread=1.39,
space=auto,
AutoFakeBold
]{ctexbook}

\else

\LoadClass[
openright,
a4paper,
oneside,
UTF8,
zihao=-4,
scheme=plain,
linespread=1.39,
space=auto,
AutoFakeBold
]{ctexbook}

\fi


% ============================================================================
% 4. Required Packages
% 4. 必要宏包
% ============================================================================

% ----------------------------------------------------------------------------
% 4.1 General Utilities
% 4.1 通用工具
% ----------------------------------------------------------------------------

\RequirePackage{xparse}        % Command definitions / 命令定义
\RequirePackage{environ}       % Environment processing / 环境处理
\RequirePackage{calc}          % Length calculations / 长度计算
\RequirePackage{iftex}         % Compiler detection / 编译器检测
\RequirePackage{fontspec}      % System fonts / 系统字体
\RequirePackage{xcolor}        % Color management / 颜色管理
\RequirePackage{xspace}        % Automatic spacing / 自动空格
\RequirePackage{pifont}        % Special symbols / 特殊符号
\RequirePackage{metalogo}      % TeX logos / TeX 标志
\RequirePackage{varwidth}      % Variable-width boxes / 可变宽度文本框
\RequirePackage{changepage}    % Page checking / 页面检查
\RequirePackage{afterpage}     % Deferred page commands / 延迟页面命令


% ----------------------------------------------------------------------------
% 4.2 Mathematics and Scientific Typesetting
% 4.2 数学公式及科学排版
% ----------------------------------------------------------------------------

\RequirePackage{amsmath}
\RequirePackage{amsfonts}
\RequirePackage{amssymb}

\RequirePackage[version=4]{mhchem}

\RequirePackage{siunitx}
\RequirePackage{upgreek}

% Mathematical theorem environments are defined in cquthesis.cfg.
% 数学定理环境在 cquthesis.cfg 中定义。

\RequirePackage[amsmath,thmmarks,hyperref]{ntheorem}


% ----------------------------------------------------------------------------
% 4.3 Figures and External PDF Documents
% 4.3 图片及外部 PDF 文档
% ----------------------------------------------------------------------------

\RequirePackage{graphicx}
\RequirePackage{pdfpages}
\RequirePackage{newfloat}
\RequirePackage{caption}
\RequirePackage[labelformat=simple]{subcaption}
\RequirePackage{bicaption}


% ----------------------------------------------------------------------------
% 4.4 Academic Tables
% 4.4 学术表格
% ----------------------------------------------------------------------------

\RequirePackage{array}
\RequirePackage{tabularx}
\RequirePackage{booktabs}
\RequirePackage{longtable}
\RequirePackage{multirow}
\RequirePackage{diagbox}


% ----------------------------------------------------------------------------
% 4.5 Lists and Footnotes
% 4.5 列表及脚注
% ----------------------------------------------------------------------------

\RequirePackage[shortlabels,inline]{enumitem}

\RequirePackage[
bottom,
perpage,
hang,
symbol*
]{footmisc}


% ----------------------------------------------------------------------------
% 4.6 Programming Code
% 4.6 程序代码
% ----------------------------------------------------------------------------

\RequirePackage{listings}


% ----------------------------------------------------------------------------
% 4.7 References and Citations
% 4.7 参考文献及引用
% ----------------------------------------------------------------------------
%
% Numerical citations are enabled by default.
% 默认使用数字编号引用格式。
%
% Consecutive citation numbers are automatically compressed.
% 连续的参考文献编号将自动合并。
% ----------------------------------------------------------------------------

\RequirePackage[
numbers,
square,
comma,
super,
sort&compress
]{natbib}


% ----------------------------------------------------------------------------
% 4.8 Hyperlinks and PDF Bookmarks
% 4.8 超链接及 PDF 书签
% ----------------------------------------------------------------------------

\RequirePackage[
hyperfootnotes=false
]{hyperref}

\hypersetup{
	unicode=true,
	linktoc=all,
	bookmarksnumbered=true,
	bookmarksopen=true,
	bookmarksopenlevel=1,
	breaklinks=true,
	colorlinks=false,
	plainpages=false,
	pdfborder={0 0 0}
}

\urlstyle{same}


% ----------------------------------------------------------------------------
% 4.9 Table of Contents Formatting
% 4.9 目录格式
% ----------------------------------------------------------------------------

\RequirePackage{tocloft}


% ============================================================================
% 5. Font and Paragraph Settings
% 5. 字体及段落设置
% ============================================================================
%
% The English font should be selected in main.tex.
% 英文字体应在 main.tex 中设置。
%
% Example / 示例
%
% \setmainfont{Times New Roman}
%
% Chinese fonts are managed by ctexbook.
% 中文字体由 ctexbook 文档类管理。
% ============================================================================

\ifXeTeX
\defaultfontfeatures{Ligatures=TeX}
\fi

% Avoid excessive vertical stretching between paragraphs.
% 避免段落之间出现过大的垂直拉伸。

\raggedbottom

% Enable indentation after section headings.
% 启用章节标题后首段缩进。

\let\@afterindentfalse\@afterindenttrue

\@afterindenttrue

% Set paragraph spacing.
% 设置段落间距。

\setlength{\parskip}{0.1\baselineskip}

% Configure Chinese punctuation and mixed-language spacing.
% 设置中文标点符号及中英文混排间距。

\ctexset{
	punct=quanjiao,
	autoindent=true,
	space=auto
}

% Configure compact enumeration and itemized lists.
% 设置紧凑的有序列表和无序列表。

\setlist{
	nosep,
	itemjoin={{；}}
}


% ============================================================================
% 6. Page Layout and Margins
% 6. 页面布局及页边距
% ============================================================================
%
% These settings are inherited from the original template.
% 以下设置沿用原始模板的页面布局。
%
% Adjust only when required by the latest university guidelines.
% 仅在学校最新格式要求发生变化时进行调整。
% ============================================================================

\RequirePackage{geometry}

\geometry{
	a4paper,
	ignoreall,
	nomarginpar,
	inner=25mm,
	outer=25mm,
	top=30mm,
	bottom=28mm,
	bindingoffset=10mm,
	head=16mm,
	headsep=11mm,
	foot=12mm,
	footnotesep=5mm
}


% ----------------------------------------------------------------------------
% 6.1 Automatic Printing Mode
% 6.1 自动打印模式
% ----------------------------------------------------------------------------
%
% The page counter is stored in maxpage.aux.
% 页面计数信息保存在 maxpage.aux 中。
%
% Multiple compilation runs may be required.
% 可能需要多次编译才能获得正确结果。
% ----------------------------------------------------------------------------

\RequirePackage{totcount}

\regtotcounter[auxfile=maxpage.aux]{page}

\if@autoprint

\ifcqu@bachelor

\ifnum\totvalue{page}>70
\@twosideprinttrue
\else
\@onesideprinttrue
\fi

\else

\ifnum\totvalue{page}>60
\@twosideprinttrue
\else
\@onesideprinttrue
\fi

\fi

\fi

\if@twosideprint

\geometry{twoside}

\ClassInfo{cquthesis}
{Double-sided printing mode enabled}

\else

\ClassInfo{cquthesis}
{Single-sided printing mode enabled}

\fi


% ============================================================================
% 7. Blank Page Management
% 7. 空白页管理
% ============================================================================
%
% Automatic blank pages may be required for double-sided
% printing and right-hand chapter openings.
%
% 双面打印及章节右页起始时可能需要自动插入空白页。
%
% To disable automatic blank pages, add the following
% command in main.tex before the document begins.
%
% 如需取消自动插入的空白页，可在 main.tex 正文开始前添加：
%
% \let\cleardoublepage\clearpage
% ============================================================================

\let\cqu@cleardoublepage\cleardoublepage

\renewcommand{\cleardoublepage}{%
	\clearpage
	{%
		\ifcqu@blankleft
		\pagestyle{style@empty}%
		\fi
		\cqu@cleardoublepage
	}%
}

\newcommand{\cqu@addblankpage}{%
	\afterpage{%
		{%
			\null
			\ifcqu@blankleft
			\pagestyle{style@empty}%
			\fi
			\clearpage
		}%
	}%
}


% ============================================================================
% 8. Front Matter, Main Matter, and Back Matter
% 8. 前置部分、正文部分及后置部分
% ============================================================================

\newif\if@backmatter

\@backmatterfalse


% ----------------------------------------------------------------------------
% 8.1 Front Matter
% 8.1 前置部分
% ----------------------------------------------------------------------------
%
% Includes abstracts, contents, lists of figures and tables,
% abbreviations, and other preliminary materials.
%
% 包括摘要、目录、插图目录、表格目录、缩略语表等前置内容。
%
% Page numbering uses uppercase Roman numerals.
% 页码使用大写罗马数字。
% ----------------------------------------------------------------------------

\renewcommand{\frontmatter}{%
	\@backmatterfalse
	\cleardoublepage
	\pagenumbering{Roman}
	\pagestyle{style@normal}
	\ctexset{
		chapter/numbering=false
	}%
}


% ----------------------------------------------------------------------------
% 8.2 Main Matter
% 8.2 正文部分
% ----------------------------------------------------------------------------
%
% Thesis chapters use Arabic page numbers.
% 论文正文章节使用阿拉伯数字页码。
% ----------------------------------------------------------------------------

\renewcommand{\mainmatter}{%
	\@backmatterfalse
	\cleardoublepage
	\pagenumbering{arabic}
	\pagestyle{style@normal}
	\ctexset{
		chapter/numbering=true
	}%
}


% ----------------------------------------------------------------------------
% 8.3 Back Matter
% 8.3 后置部分
% ----------------------------------------------------------------------------
%
% Includes acknowledgments, references, and appendices.
% 包括致谢、参考文献及附录。
%
% Appendix sections use alphabetical numbering.
% 附录各节采用英文字母编号。
% ----------------------------------------------------------------------------

\renewcommand{\backmatter}{%
	\@backmattertrue
	\cleardoublepage
	\ctexset{
		chapter/numbering=false,
		section/number=\Alph{section},
		section/name={,.},
		subsection/number=\CTEXthesection{}\arabic{subsection}
	}%
	\setcounter{chapter}{0}
	\setcounter{section}{0}
}


% ============================================================================
% 9. Headers and Footers
% 9. 页眉及页脚
% ============================================================================
%
% The following page styles provide default formatting.
% 以下页面样式提供默认排版设置。
%
% Users may override these styles in main.tex using fancyhdr.
% 用户可在 main.tex 中使用 fancyhdr 重新定义以下样式。
% ============================================================================

\RequirePackage{fancyhdr}


% ----------------------------------------------------------------------------
% 9.1 Empty Page Style
% 9.1 空白页面样式
% ----------------------------------------------------------------------------
%
% Used for pages without headers, footers, or page numbers.
% 用于无需显示页眉、页脚及页码的页面。
% ----------------------------------------------------------------------------

\fancypagestyle{style@empty}{%
	
	\fancyhf{}
	
	\renewcommand{\headrulewidth}{0pt}
	
	\renewcommand{\footrulewidth}{0pt}
	
}


% ----------------------------------------------------------------------------
% 9.2 Fixed Header Style
% 9.2 固定页眉样式
% ----------------------------------------------------------------------------

\fancypagestyle{style@fixhead}{%
	
	\fancyhf{}
	
	\fancyhead[C]{%
		\zihao{-5}
		\songti
		\nouppercase{\leftmark}%
	}
	
	\fancyfoot[C]{%
		\zihao{-5}
		\thepage
	}
	
	\renewcommand{\headrulewidth}{0.4pt}
	
	\renewcommand{\footrulewidth}{0pt}
	
}


% ----------------------------------------------------------------------------
% 9.3 Normal Page Style
% 9.3 普通页面样式
% ----------------------------------------------------------------------------

\fancypagestyle{style@normal}{%
	
	\fancyhf{}
	
	\if@twosideprint
	
	\fancyhead[EC]{%
		\zihao{-5}
		\songti
		\cqu@thesisname
	}
	
	\fancyhead[OC]{%
		\zihao{-5}
		\songti
		\nouppercase{\leftmark}%
	}
	
	\else
	
	\fancyhead[L]{%
		\zihao{-5}
		\songti
		\cqu@thesisname
	}
	
	\fancyhead[R]{%
		\zihao{-5}
		\songti
		\nouppercase{\leftmark}%
	}
	
	\fi
	
	\fancyfoot[C]{%
		\zihao{-5}
		\thepage
	}
	
	\renewcommand{\headrulewidth}{0.4pt}
	
	\renewcommand{\footrulewidth}{0pt}
	
}


% ----------------------------------------------------------------------------
% 9.4 Header Adjustment for Double-Sided Printing
% 9.4 双面打印页眉调整
% ----------------------------------------------------------------------------

\newcommand{\cqu@fixhead}{%
	
	\if@twosideprint
	
	\checkoddpage
	
	\ifoddpage
	\else
	\thispagestyle{style@fixhead}
	\fi
	
	\fi
	
}


% ----------------------------------------------------------------------------
% 9.5 Chapter Marks
% 9.5 章节页眉标记
% ----------------------------------------------------------------------------
%
% Numbered chapters display their chapter number and title.
% 编号章节显示章节编号及标题。
%
% Unnumbered chapters display only their title.
% 无编号章节仅显示标题。
% ----------------------------------------------------------------------------

\AtBeginDocument{%
	
	\pagestyle{style@empty}
	
	\renewcommand{\chaptermark}[1]{%
		
		\ifnum\value{chapter}>0
		
		\markboth{\CTEXthechapter\hskip\ccwd #1}{}
		
		\else
		
		\markboth{#1}{}
		
		\fi
	}
	
}


% ============================================================================
% 10. Chapter and Section Numbering
% 10. 章节编号
% ============================================================================
%
% Detailed chapter and section formatting is configured
% in cquthesis.cfg.
%
% 章节标题的详细格式在 cquthesis.cfg 中设置。
%
% Circled numbers are used for selected lower-level headings.
% 部分低级标题使用带圆圈的数字编号。
% ============================================================================

\def\@circlenum#1{%
	
	\ifnum\value{#1}>10
	
	\ClassError{cquthesis}
	{More than ten circled numbers are not supported}
	{Reduce the number of subsubsections.}
	
	\else
	
	\ding{\the\numexpr\value{#1}+171\relax}%
	
	\fi
}


% ============================================================================
% 11. Footnote Formatting
% 11. 脚注格式
% ============================================================================
%
% Footnotes use smaller text and a short horizontal separator.
% 脚注使用较小字号及短水平分隔线。
% ============================================================================

\def\footnoterule{%
	\vskip-3pt
	\hrule
	\@width0.3\textwidth
	\@height0.4pt
	\vskip2.6pt
}

\let\cqu@footnotesize\footnotesize

\renewcommand{\footnotesize}{%
	\cqu@footnotesize
	\zihao{-5}
}

\footnotemargin1.5em\relax

\let\cqu@makefnmark\@makefnmark

\def\cqu@@makefnmark{%
	\mbox{{\normalfont\@thefnmark}}%
}

\pretocmd{\@makefntext}
{\let\@makefnmark\cqu@@makefnmark}
{}{}

\apptocmd{\@makefntext}
{\let\@makefnmark\cqu@makefnmark}
{}{}


% ============================================================================
% 12. Mathematical Equations and Theorems
% 12. 数学公式及定理
% ============================================================================
%
% Example / 示例
%
% \begin{equation}
	%     E = mc^2
	%     \label{eq:energy}
	% \end{equation}
%
% Reference an equation using \eqref{eq:energy}.
% 使用 \eqref{eq:energy} 引用数学公式。
% ============================================================================

% Allow long mathematical expressions to break across pages.
% 允许多行数学公式跨页显示。

\allowdisplaybreaks[4]

% Equation reference format.
% 数学公式引用格式。

\renewcommand{\eqref}[1]{%
	\cqueqshortname
	\textup{(\ref{#1})}%
}

% Default theorem body font.
% 默认定理正文字体。

\theorembodyfont{\rmfamily\songti}

% Default theorem heading font.
% 默认定理标题字体。

\theoremheaderfont{\rmfamily\heiti}


% ============================================================================
% 13. Figure, Table, and Equation Numbering
% 13. 插图、表格及公式编号
% ============================================================================
%
% Main chapters use chapter-based numbering.
% 正文采用基于章节的编号方式。
%
% Examples / 示例
%
% Figure 3.1 / 图 3.1
% Table  4.2 / 表 4.2
% Equation (2.1) / 公式（2.1）
%
% Appendix numbering follows the appendix section structure.
% 附录编号遵循附录章节结构。
% ============================================================================

\newcommand{\cqu@number}[1]{%
	\if@backmatter
	\CTEXthesection\arabic{#1}%
	\else
	\ifnum\value{chapter}>0
	\thechapter.%
	\fi
	\arabic{#1}%
	\fi
}

\AtBeginDocument{%
	
	\renewcommand{\thefigure}{%
		\cqu@number{figure}%
	}
	
	\renewcommand{\thetable}{%
		\cqu@number{table}%
	}
	
	\renewcommand{\theequation}{%
		\cqu@number{equation}%
	}
	
}


% ============================================================================
% 14. Floating Object Placement
% 14. 浮动对象位置
% ============================================================================
%
% These settings control the spacing and placement of
% figures, tables, and other floating environments.
%
% 以下设置用于控制插图、表格及其他浮动环境的位置和间距。
%
% Common placement options / 常用位置参数
%
% h = Here / 当前位置
% t = Top / 页面顶部
% b = Bottom / 页面底部
% p = Float page / 独立浮动页面
% ============================================================================

\setlength{\floatsep}{20bp plus 2bp minus 2bp}

\setlength{\intextsep}{20bp plus 2bp minus 2bp}

\setlength{\textfloatsep}{20bp plus 2bp minus 2bp}

\setlength{\@fptop}{6bp plus 2bp}

\setlength{\@fpsep}{12bp plus 2bp}

\setlength{\@fpbot}{6bp plus 2bp}

\renewcommand{\textfraction}{0.15}

\renewcommand{\topfraction}{0.85}

\renewcommand{\bottomfraction}{0.65}

\renewcommand{\floatpagefraction}{0.60}


% ============================================================================
% 15. Figure and Table Captions
% 15. 插图及表格标题
% ============================================================================
%
% Figure captions should normally appear below figures.
% 插图标题通常位于图片下方。
%
% Table captions should normally appear above tables.
% 表格标题通常位于表格上方。
%
% Always place \label after \caption.
% 请始终将 \label 放在 \caption 之后。
% ============================================================================

\DeclareCaptionLabelFormat{cqu}{%
	{\zihao{5}\rmfamily\songti #1~#2}%
}

\DeclareCaptionLabelSeparator{cqu}{%
	\hspace{0.5\ccwd}%
}

\DeclareCaptionFont{cqu}{%
	\zihao{5}
	\rmfamily
	\songti
}

\captionsetup{
	justification=centerlast,
	labelformat=cqu,
	labelsep=cqu,
	font=cqu
}

\captionsetup[table]{
	position=top,
	belowskip=6bp,
	aboveskip=0bp
}

\captionsetup[figure]{
	position=bottom,
	belowskip=0bp,
	aboveskip=6bp
}

\captionsetup[sub]{
	font=cqu,
	skip=6bp
}

% Subfigure numbering / 子图编号

\renewcommand{\thesubfigure}{(\alph{subfigure})}

% Subtable numbering / 子表编号

\renewcommand{\thesubtable}{(\alph{subtable})}


% ============================================================================
% 16. Bilingual Captions
% 16. 双语图表标题
% ============================================================================
%
% Standard English caption / 普通英文标题
%
% \caption{Overview of the proposed method.}
%
% Standard Chinese caption / 普通中文标题
%
% \caption{所提出方法的总体结构。}
%
% Bilingual caption / 双语标题
%
% \bicaption
%     {所提出方法的总体结构。}
%     {Overview of the proposed method.}
%
% Caption names can be adjusted in cquthesis.cfg.
% 图表标题名称可在 cquthesis.cfg 中修改。
% ============================================================================

\DeclareCaptionOption{bi-first}[]{%
	\def\tablename{\shorttablename}%
	\def\figurename{\shortfigurename}%
}

\DeclareCaptionOption{bi-second}[]{%
	\def\tablename{\shorttablenameEN}%
	\def\figurename{\shortfigurenameEN}%
}

\captionsetup[bi-first]{bi-first}

\captionsetup[bi-second]{bi-second}

% Define separate English figure and table lists.
% 定义独立的英文插图目录及表格目录。

\DeclareFloatingEnvironment[
fileext=lofEN
]{figuresEN}[\shortfigurenameEN][\listoffiguresnameEN]

\DeclareFloatingEnvironment[
fileext=lotEN
]{tablesEN}[\shorttablenameEN][\listoftablesnameEN]

\if@bicombined

% Both captions appear in the standard list.
% 双语标题显示在同一标准目录中。

\else

\if@biapart

\captionsetup[bi-second]{listtype+=sEN}

\else

\captionsetup[bi-second]{list=false}

\fi

\fi


% ============================================================================
% 17. Academic Table Formatting
% 17. 学术表格格式
% ============================================================================
%
% Recommended environments / 推荐使用的表格环境
%
% tabular     = Standard tables / 普通表格
% tabularx    = Adjustable-width tables / 自动宽度表格
% longtable   = Multi-page tables / 跨页表格
%
% Recommended horizontal rules / 推荐使用的表格横线
%
% \toprule
% \midrule
% \bottomrule
% ============================================================================

\AtBeginEnvironment{tabularx}{\zihao{5}}

\AtBeginEnvironment{longtable}{\zihao{5}}

\setlength{\tabcolsep}{12pt}

\renewcommand{\tabularxcolumn}[1]{m{#1}}

% Create a table cell with additional vertical spacing.
% 创建具有额外垂直间距的表格单元格。

\newcommand{\bigcell}[1]{%
	\vspace{6pt}%
	\begin{varwidth}{\linewidth}
		#1
	\end{varwidth}%
	\vspace{6pt}%
}

% Create a centered table heading.
% 创建居中的表格标题单元格。

\newcommand{\headcell}[1]{%
	\multicolumn{1}{c}{\heiti #1}%
}

% Customize the horizontal spacing between columns.
% 自定义表格列之间的水平间距。

\newcommand{\colsep}[1][12pt]{%
	\setlength{\tabcolsep}{#1}%
}

% Configure spacing before and after multi-page tables.
% 设置跨页表格前后的垂直间距。

\setlength{\LTpre}{\bigskipamount}

\setlength{\LTpost}{\bigskipamount}


% ============================================================================
% 18. Programming Code Listings
% 18. 程序代码排版
% ============================================================================
%
% This section provides optional programming code environments
% for computer science and engineering theses.
%
% 本部分为计算机科学及工程类学位论文提供可选的代码排版环境。
%
% Example / 示例
%
% \begin{Python}
	% def add(a, b):
	%     return a + b
	% \end{Python}
%
% Algorithm pseudocode can be configured separately in main.tex
% using the algorithm and algpseudocode packages.
%
% 算法伪代码可在 main.tex 中通过 algorithm 和
% algpseudocode 宏包单独设置。
% ============================================================================

\lstdefinestyle{lstStyleBase}{
	basicstyle=\footnotesize\ttfamily,
	aboveskip=\medskipamount,
	belowskip=\medskipamount,
	lineskip=0pt,
	boxpos=c,
	showlines=false,
	extendedchars=true,
	tabsize=2,
	showtabs=false,
	showspaces=false,
	showstringspaces=false,
	numbers=left,
	numberstyle=\tiny,
	linewidth=\linewidth,
	xleftmargin=4pt,
	xrightmargin=0pt,
	breaklines=true,
	breakatwhitespace=false,
	breakindent=0pt,
	breakautoindent=true,
	columns=flexible,
	keepspaces=true,
	framesep=3pt,
	rulesep=2pt,
	framerule=1pt,
	backgroundcolor=\color{gray!5},
	stringstyle=\color{green!40!black},
	keywordstyle=\bfseries\color{blue!50!black},
	commentstyle=\slshape\color{black!60}
}

% C++ programming language.
% C++ 编程语言。

\lstdefinestyle{lstStyleCplus}{
	style=lstStyleBase,
	frame=l,
	rulecolor=\color{blue},
	language=C++
}

% Python programming language.
% Python 编程语言。

\lstdefinestyle{lstStylePython}{
	style=lstStyleBase,
	frame=l,
	rulecolor=\color{cyan},
	language=Python
}

\lstnewenvironment{C++}
{\lstset{style=lstStyleCplus}}
{}

\lstnewenvironment{Cplus}
{\lstset{style=lstStyleCplus}}
{}

\lstnewenvironment{Python}
{\lstset{style=lstStylePython}}
{}


% ============================================================================
% 19. Automatic Table Row Numbering
% 19. 表格自动行编号
% ============================================================================
%
% Available numbering styles / 可用编号格式
%
% 1 = 1, 2, 3
% 2 = A, B, C
% 3 = a, b, c
% 4 = I, II, III
% 5 = i, ii, iii
% 6 = Footnote symbols / 脚注符号
%
% Use \rownum to generate the next row number.
% 使用 \rownum 自动生成下一行编号。
%
% Use \resetrownum to restart numbering.
% 使用 \resetrownum 重置编号。
% ============================================================================

\newcounter{cquXuHao}

\newcounter{cquXuHaoType}

\setcounter{cquXuHaoType}{1}

\newcommand{\xuhaoseparator}{}

\newcommand{\xuhaotype}[1][1]{%
	\ifnum#1<1
	\ClassError{cquthesis}
	{Invalid row numbering style}
	{Select a value from 1 to 6.}%
	\else
	\ifnum#1>6
	\ClassError{cquthesis}
	{Invalid row numbering style}
	{Select a value from 1 to 6.}%
	\else
	\setcounter{cquXuHaoType}{#1}%
	\fi
	\fi
}

\newcommand{\output@xuhao}{%
	\ifcase\value{cquXuHaoType}
	\or \arabic{cquXuHao}%
	\or \Alph{cquXuHao}%
	\or \alph{cquXuHao}%
	\or \Roman{cquXuHao}%
	\or \roman{cquXuHao}%
	\or \fnsymbol{cquXuHao}%
	\fi
}

\newcommand{\resetxuhao}{%
	\setcounter{cquXuHao}{0}%
}

\newcommand{\xuhao}[1][0]{%
	\ifnum#1=1
	\resetxuhao
	\fi
	\stepcounter{cquXuHao}%
	\output@xuhao
	\xuhaoseparator
	\xspace
}

\let\rownum\xuhao
\let\resetrownum\resetxuhao
\let\rownumtype\xuhaotype
\let\setxuhao\xuhaotype
\let\rownumseparator\xuhaoseparator


% ============================================================================
% 20. Anonymous Review Support
% 20. 匿名评审支持
% ============================================================================
%
% Enable anonymous review mode in main.tex using:
% 在 main.tex 中使用以下选项启用匿名评审模式：
%
% blindtrail=true
%
% Example / 示例
%
% \secretize{Author Name}
%
% Content marked with this command is replaced by asterisks
% when anonymous review mode is enabled.
%
% 启用匿名评审模式后，使用该命令标记的内容将显示为星号。
%
% IMPORTANT / 重要提示
%
% External PDFs, images, document metadata, and unmarked
% personal information must be anonymized separately.
%
% 外部 PDF、图片、文档元数据及未标记的个人信息
% 必须单独进行匿名化处理。
% ============================================================================

\newcommand{\secretize}[1]{%
	\ifcqu@blindtrail
	***%
	\else
	#1%
	\fi
}

\NewEnviron{secretizeEnv}{%
	\ifcqu@blindtrail
	\else
	\BODY
	\fi
}


% ============================================================================
% 21. External Cover and Authorization Pages
% 21. 外部封面及授权声明页
% ============================================================================
%
% This customized template uses Microsoft Word documents
% to prepare the first three pages of the thesis.
%
% 本定制模板使用 Microsoft Word 文档制作论文的前三页。
%
% Internal cover and authorization generation commands
% have been removed from this document class.
%
% 本文档类已移除内部封面及授权声明页生成命令。
%
% Required folder / 所需文件夹
%
% frontmatter/
%
% Required files / 所需文件
%
% frontmatter/cover.docx
% frontmatter/cover.pdf
% frontmatter/Authorization_Page.docx
% frontmatter/Authorization_Page.pdf
%
% Page 1 / 第一页
% Chinese thesis cover / 中文论文封面
%
% Page 2 / 第二页
% English thesis cover / 英文论文封面
%
% Page 3 / 第三页
% Originality declaration and authorization statement.
% 学位论文独创性声明及使用授权书。
%
% Instructions / 使用说明
%
% 1. Edit the DOCX files using Microsoft Word.
%    使用 Microsoft Word 编辑 DOCX 文件。
%
% 2. Export the documents as A4-size PDF files.
%    将文档导出为 A4 纸张尺寸的 PDF 文件。
%
% 3. Replace the existing PDF files.
%    替换原有的 PDF 文件。
%
% 4. Compile main.tex using XeLaTeX.
%    使用 XeLaTeX 编译 main.tex。
%
% The following commands belong in main.tex immediately
% after \begin{document}.
	%
	% 以下命令应放置在 main.tex 的 \begin{document} 之后。
		%
		% \includepdf[
		%     pages=-,
		%     fitpaper=true,
		%     pagecommand={\thispagestyle{empty}}
		% ]{frontmatter/cover.pdf}
		%
		% \includepdf[
		%     pages=-,
		%     pagecommand={\thispagestyle{empty}}
		% ]{frontmatter/Authorization_Page.pdf}
		%
		% Do not activate the above commands in this class file.
		% 请勿在本文档类文件中启用上述命令。
		% ============================================================================
		
		
		% ============================================================================
		% 22. Chinese and English Keywords
		% 22. 中英文关键词
		% ============================================================================
		%
		% Define keywords in contents/abstract.tex.
		% 请在 contents/abstract.tex 中定义关键词。
		%
		% Separate individual keywords using English commas.
		% 请使用英文逗号分隔各个关键词。
		%
		% Example / 示例
		%
		% \ckeywords{人工智能,机器学习,深度学习}
		%
		% \ekeywords{Artificial Intelligence,Machine Learning,
			% Deep Learning}
		%
		% Separators are configured in cquthesis.cfg.
		% 关键词分隔符在 cquthesis.cfg 中设置。
		% ============================================================================
		
		\def\cqu@ckeywords{}
		
		\def\cqu@ekeywords{}
		
		\newcommand{\ckeywords}[1]{%
			\gdef\cqu@ckeywords{#1}%
		}
		
		\newcommand{\ekeywords}[1]{%
			\gdef\cqu@ekeywords{#1}%
		}
		
		\define@key{cqu}{ckeywords}{%
			\ckeywords{#1}%
		}
		
		\define@key{cqu}{ekeywords}{%
			\ekeywords{#1}%
		}
		
		\newcommand{\cqusetup}[1]{%
			\kvsetkeys{cqu}{#1}%
		}
		
		% Format comma-separated keywords using the appropriate
		% Chinese or English separator.
		%
		% 根据语言设置使用相应的中英文关键词分隔符。
		
		\newcommand{\cqu@printkeywords}[2]{%
			\begingroup
			\def\cqu@separator{}%
			\@for\cqu@keyword:=#1\do{%
				\cqu@separator
				\expandafter\ignorespaces\cqu@keyword
				\def\cqu@separator{#2}%
			}%
			\endgroup
		}
		
		
		% ============================================================================
		% 23. Chinese and English Abstracts
		% 23. 中英文摘要
		% ============================================================================
		%
		% Abstract content is stored in contents/abstract.tex.
		% 摘要内容保存在 contents/abstract.tex 中。
		%
		% Chinese abstract environment / 中文摘要环境
		%
		% \begin{cabstract}
			%     在此填写中文摘要。
			% \end{cabstract}
		%
		% English abstract environment / 英文摘要环境
		%
		% \begin{eabstract}
			%     Write the English abstract here.
			% \end{eabstract}
		%
		% Generate both abstracts using \makeabstract in main.tex.
		% 在 main.tex 中使用 \makeabstract 生成中英文摘要。
		% ============================================================================
		
		\def\cqu@cabstract{}
		
		\def\cqu@eabstract{}
		
		% Store Chinese abstract content.
		% 保存中文摘要内容。
		
		\newcommand{\cqu@@cabstract}[1]{%
			\long\gdef\cqu@cabstract{#1}%
		}
		
		\newenvironment{cabstract}
		{\Collect@Body\cqu@@cabstract}
		{}
		
		% Store English abstract content.
		% 保存英文摘要内容。
		
		\newcommand{\cqu@@eabstract}[1]{%
			\long\gdef\cqu@eabstract{#1}%
		}
		
		\newenvironment{eabstract}
		{\Collect@Body\cqu@@eabstract}
		{}
		
		
		% ----------------------------------------------------------------------------
		% 23.1 Generate Both Abstracts
		% 23.1 生成中英文摘要
		% ----------------------------------------------------------------------------
		
		\newcommand{\makeabstract}{%
			
			\cleardoublepage
			
			\normalsize
			
			\cqu@makeabstract
			
		}
		
		\newcommand{\cqu@makeabstract}{%
			
			% Chinese abstract / 中文摘要
			
			\clearpage
			
			\chapter[\cqu@cabstract@tocname]
			{\cqu@cabstract@name}
			
			\pagestyle{style@normal}
			
			\cqu@fixhead
			
			\pagenumbering{Roman}
			
			\cqu@cabstract
			
			\par
			
			\vskip12bp
			
			\cqu@put@kw
			{\heiti\cqu@ckw@title\cqu@title@separatorCN}
			{%
				\cqu@printkeywords
				{\cqu@ckeywords}
				{\cqu@ckeywords@separator}%
			}
			
			% Optional page adjustment for double-sided printing.
			% 双面打印时可选的页面调整。
			
			\if@twosideprint
			
			\ifcqu@openany
			
			\ifcqu@abstractopenright
			
			\cqu@addblankpage
			
			\fi
			
			\fi
			
			\fi
			
			% English abstract / 英文摘要
			
			\chapter[\cqu@eabstract@tocname]
			{\textbf{\cqu@eabstract@name}}
			
			\cqu@fixhead
			
			\cqu@eabstract
			
			\par
			
			\vskip12bp
			
			\cqu@put@kw
			{\textbf{\cqu@ekw@title\cqu@title@separatorEN}}
			{%
				\cqu@printkeywords
				{\cqu@ekeywords}
				{\cqu@ekeywords@separator}%
			}
			
		}
		
		
		% ----------------------------------------------------------------------------
		% 23.2 Keyword Alignment
		% 23.2 关键词对齐
		% ----------------------------------------------------------------------------
		%
		% Wrapped keyword lines align with the beginning of
		% the first keyword.
		%
		% 当关键词超过一行时，后续行与第一个关键词的起始位置对齐。
		% ----------------------------------------------------------------------------
		
		\newbox\cqu@kw
		
		\newcommand{\cqu@put@kw}[2]{%
			
			\begingroup
			
			\setbox\cqu@kw=\hbox{#1}
			
			\noindent
			
			\hangindent=\wd\cqu@kw
			
			\hangafter=1
			
			\box\cqu@kw#2\par
			
			\endgroup
			
		}
		
		
		% ============================================================================
		% 24. List of Abbreviations and Symbols
		% 24. 缩略语及符号说明
		% ============================================================================
		%
		% This section is optional.
		% 本部分为可选内容。
		%
		% Whether this section is required depends on the college,
		% degree program, and research discipline.
		%
		% 是否需要本部分取决于所在学院、学位项目及研究学科的要求。
		%
		% Edit contents/denotation.tex to define abbreviations.
		% 请在 contents/denotation.tex 中定义缩略语。
		%
		% Example / 示例
		%
		% \begin{denotation}
			%
			%     \item[AI] Artificial Intelligence（人工智能）
			%
			%     \item[ML] Machine Learning（机器学习）
			%
			%     \item[DL] Deep Learning（深度学习）
			%
			% \end{denotation}
		% ============================================================================
		
		\newlist{cqu@denotation}{description}{1}
		
		\setlist[cqu@denotation]{
			nosep,
			font=\normalfont,
			align=left,
			leftmargin=!,
			labelindent=0mm,
			labelwidth=25mm,
			labelsep*=5mm,
			itemindent=0mm
		}
		
		\NewDocumentEnvironment{denotation}{O{20mm} O{30mm}}
		{%
			
			\chapter*{\cqu@denotation@name}
			
			\chaptermark{\cqu@denotation@name}
			
			\cqu@fixhead
			
			\zihao{-4}
			
			\begin{cqu@denotation}[
				labelindent=#1,
				labelwidth=#2
				]
				
			}
			{%
				
			\end{cqu@denotation}
			
		}
		
		
		% ============================================================================
		% 25. Table of Contents
		% 25. 论文目录
		% ============================================================================
		%
		% tocdepth controls the levels displayed in the contents.
		% tocdepth 用于控制目录中显示的标题层级。
		%
		% 0 = Chapter / 章
		% 1 = Section / 节
		% 2 = Subsection / 小节
		% 3 = Subsubsection / 子小节
		%
		% The value can be overridden in main.tex.
		% 可在 main.tex 中重新设置该参数。
		% ============================================================================
		
		\setcounter{tocdepth}{2}
		
		\setcounter{secnumdepth}{3}
		
		\setlength{\cftbeforechapskip}{1mm}
		
		
		% ----------------------------------------------------------------------------
		% 25.1 Contents Indentation
		% 25.1 目录缩进
		% ----------------------------------------------------------------------------
		
		\ifcqu@liberalformat
		
		\cftsetindents{chapter}{0em}{1.5em}
		
		\cftsetindents{section}{1.9em}{0.9em}
		
		\cftsetindents{subsection}{4.0em}{1.5em}
		
		\else
		
		\cftsetindents{section}{1.5em}{2.2em}
		
		\cftsetindents{subsection}{3.7em}{2.9em}
		
		\fi
		
		
		% ----------------------------------------------------------------------------
		% 25.2 Optional Contents Font Settings
		% 25.2 可选目录字体设置
		% ----------------------------------------------------------------------------
		
		\ifcqu@seriftoc
		
		\renewcommand{\cftchapfont}{\zihao{4}\heiti}
		
		\renewcommand{\cftsecfont}{\zihao{5}\heiti}
		
		\renewcommand{\cftsubsecfont}{\zihao{5}}
		
		\fi
		
		
		% ============================================================================
		% 26. List of Figures, Tables, and Equations
		% 26. 插图目录、表格目录及公式目录
		% ============================================================================
		%
		% These lists are generated automatically from captions
		% and equation list entries.
		%
		% 以下目录根据图表标题及公式目录条目自动生成。
		%
		% Add the required commands in main.tex.
		% 请在 main.tex 中添加所需的目录命令。
		%
		% \tableofcontents   = Table of Contents / 论文目录
		% \listoffigures     = List of Figures / 插图目录
		% \listoftables      = List of Tables / 表格目录
		% \listofequations   = List of Equations / 公式目录
		%
		% Separate English lists can be used with bilingual captions.
		% 使用双语标题时，可生成独立的英文目录。
		%
		% \listoffiguresEN
		% \listoftablesEN
		% \listofequationsEN
		%
		% These lists are optional and may be adjusted according
		% to the requirements of each college and degree program.
		%
		% 以上目录均可根据学院及学位项目的要求进行调整。
		% ============================================================================
		
		\newlistof[chapter]
		{equations}
		{equ}
		{\listofequationsname}
		
		\newlistof[chapter]
		{equationsEN}
		{equEN}
		{\listofequationsnameEN}
		
		
		% ----------------------------------------------------------------------------
		% 26.1 Add Equations to the Equation List
		% 26.1 将公式添加到公式目录
		% ----------------------------------------------------------------------------
		%
		% Example / 示例
		%
		% \begin{equation}
			%     y = ax+b
			%     \label{eq:linear}
			% \end{equation}
		%
		% \listeq{线性方程}[Linear Equation]
		% ----------------------------------------------------------------------------
		
		\DeclareDocumentCommand{\listeq}{m o}{%
			
			\addcontentsline{equ}{equations}
			{\protect\numberline{\theequation}#1}
			
			\IfValueT{#2}{%
				
				\if@bicombined
				
				\addcontentsline{equ}{equations}
				{\protect\numberline{\theequation}#2}
				
				\else
				
				\if@biapart
				
				\addcontentsline{equEN}{equationsEN}
				{\protect\numberline{\theequation}#2}
				
				\fi
				
				\fi
				
			}%
			
		}
		
		\setlength{\cftequationsnumwidth}{2.5em}
		
		\setlength{\cftequationsENnumwidth}{2.5em}
		
		\let\eqlist\listeq
		
		
		% ----------------------------------------------------------------------------
		% 26.2 Contents and List Title Formatting
		% 26.2 目录标题格式
		% ----------------------------------------------------------------------------
		
		\tocloftpagestyle{style@normal}
		
		\renewcommand{\cfttoctitlefont}{%
			\phantomsection
			\pdfbookmark[0]{\contentsname}{cqu-contents}%
			\cqu@fixhead
			\hfill
			\bfseries
			\heiti
			\zihao{3}
		}
		
		\renewcommand{\cftloftitlefont}{%
			\cqu@fixhead
			\hfill
			\bfseries
			\heiti
			\zihao{3}
		}
		
		\renewcommand{\cftlottitlefont}{%
			\cqu@fixhead
			\hfill
			\bfseries
			\heiti
			\zihao{3}
		}
		
		\renewcommand{\cftequtitlefont}{%
			\cqu@fixhead
			\hfill
			\heiti
			\zihao{3}
		}
		
		\renewcommand{\cftequENtitlefont}{%
			\cqu@fixhead
			\hfill
			\heiti
			\zihao{3}
		}
		
		\renewcommand{\cftaftertoctitle}{\hfill}
		
		\renewcommand{\cftafterloftitle}{\hfill}
		
		\renewcommand{\cftafterlottitle}{\hfill}
		
		\renewcommand{\cftafterequtitle}{\hfill}
		
		\renewcommand{\cftafterequENtitle}{\hfill}
		
		
		% ----------------------------------------------------------------------------
		% 26.3 Dotted Leaders and Page Numbers
		% 26.3 目录引导线及页码
		% ----------------------------------------------------------------------------
		
		\renewcommand{\cftdot}{…}
		
		\renewcommand{\cftdotsep}{0}
		
		\renewcommand{\cftchapdotsep}{\cftdotsep}
		
		\renewcommand{\cftchapleader}{%
			\cftdotfill{\cftchapdotsep}%
		}
		
		\renewcommand{\cftsecleader}{%
			\cftdotfill{\cftdotsep}%
		}
		
		\ifcqu@continuoustoc
		
		% Allow consecutive lists without forced page breaks.
		% 允许多个目录连续排版，不强制分页。
		
		\else
		
		\renewcommand{\@cfttocstart}{\cleardoublepage}
		
		\renewcommand{\@cfttocfinish}{\cleardoublepage}
		
		\fi
		
		
		% ============================================================================
		% 27. Unnumbered Chapters
		% 27. 无编号章节
		% ============================================================================
		%
		% Use \chapterstar to create an unnumbered chapter
		% that is automatically included in the table of contents.
		%
		% 使用 \chapterstar 创建无编号章节，
		% 并自动将其添加到论文目录中。
		%
		% Example / 示例
		%
		% \chapterstar{Acknowledgments}
		%
		% Use \chapter* when no entry in the contents is required.
		% 如果无需添加目录条目，请使用 \chapter*。
		% ============================================================================
		
		\newcommand{\chapterstar}[1]{%
			
			\chapter*{#1}
			
			\phantomsection
			
			\markboth{#1}{}
			
			\addcontentsline{toc}{chapter}{#1}
			
		}
		
		
		% ============================================================================
		% 28. Bibliography and Citation Formatting
		% 28. 参考文献及引用格式
		% ============================================================================
		%
		% The bibliography database is normally located at:
		% 参考文献数据库通常位于：
		%
		% ref/refs.bib
		%
		% Required commands in main.tex / main.tex 中所需命令
		%
		% \bibliographystyle{cqunumerical}
		% \bibliography{ref/refs}
		%
		% Standard citation / 普通引用
		%
		% \cite{reference_key}
		%
		% Multiple citations / 多篇文献引用
		%
		% \cite{reference_one,reference_two}
		%
		% Inline citation / 行内引用
		%
		% \inlinecite{reference_key}
		% ============================================================================
		
		\bibpunct{[}{]}{,}{s}{}{,}
		
		
		% ----------------------------------------------------------------------------
		% 28.1 Superscript Citations
		% 28.1 上标引用
		% ----------------------------------------------------------------------------
		
		\renewcommand{\NAT@citesuper}[3]{%
			\ifNAT@swa
			\unskip
			\kern1pt
			\textsuperscript{\NAT@@open #1\NAT@@close}%
			\if*#3*%
			\else
			\ (#3)%
			\fi
			\else
			#1%
			\fi
			\endgroup
		}
		
		
		% ----------------------------------------------------------------------------
		% 28.2 Inline Citations
		% 28.2 行内引用
		% ----------------------------------------------------------------------------
		
		\DeclareRobustCommand{\inlinecite}{\@inlinecite}
		
		\def\@inlinecite#1{%
			\begingroup
			\let\@cite\NAT@citenum
			\citep{#1}%
			\endgroup
		}
		
		\let\onlinecite\inlinecite
		
		
		% ----------------------------------------------------------------------------
		% 28.3 Bibliography Heading and Font Size
		% 28.3 参考文献标题及字号
		% ----------------------------------------------------------------------------
		%
		% The bibliography is automatically included in the contents.
		% 参考文献将自动添加到论文目录中。
		% ----------------------------------------------------------------------------
		
		\renewcommand{\bibsection}{%
			
			\chapter*{\cqu@bib@name}
			
			\phantomsection
			
			\markboth{\cqu@bib@name}{}
			
			\addcontentsline{toc}{chapter}{\cqu@bib@name}
			
		}
		
		\renewcommand{\bibfont}{\zihao{5}}
		
		\setlength{\bibsep}{1mm}
		
		\renewcommand{\@biblabel}[1]{%
			\zihao{5}[#1]%
		}
		
		
		% ============================================================================
		% 29. Load External Configuration
		% 29. 加载外部配置文件
		% ============================================================================
		%
		% The cquthesis.cfg file contains additional formatting
		% definitions and language-dependent settings.
		%
		% cquthesis.cfg 文件包含其他排版定义及语言相关设置。
		%
		% It controls the following elements:
		% 该文件主要控制以下内容：
		%
		% 1. Chapter and section heading styles.
		%    章节标题格式。
		%
		% 2. Chinese and English abstract titles.
		%    中英文摘要标题。
		%
		% 3. Figure and table names.
		%    插图及表格名称。
		%
		% 4. Mathematical theorem environments.
		%    数学定理环境。
		%
		% 5. Bibliography and appendix titles.
		%    参考文献及附录标题。
		%
		% 6. Footnote symbols and keyword separators.
		%    脚注符号及关键词分隔符。
		%
		% Do not delete cquthesis.cfg from the project directory.
		% 请勿从项目目录中删除 cquthesis.cfg 文件。
		% ============================================================================
		
		\AtEndOfClass{%
			
			\InputIfFileExists{cquthesis.cfg}
			{}
			{%
				\ClassError{cquthesis}
				{The configuration file cquthesis.cfg was not found}
				{Place cquthesis.cfg in the main project directory.}%
			}%
			
		}
		
		
		% ============================================================================
		% End of Document Class
		% 文档类结束
		% ============================================================================
		%
		% CQU-Thesis-LaTeX-Template
		%
		% Customized and maintained by Mirage Rahman (何善)
		% 二次开发与维护：Mirage Rahman（何善）
		%
		% Email / 电子邮箱
		% miraj.ai.edu.uk@outlook.com
		%
		% ============================================================================
		
		\endinput
		
		%% End of file `cquthesis.cls'.