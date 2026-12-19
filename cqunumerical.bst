% ============================================================================
% Chongqing University Thesis LaTeX Template
% 重庆大学学位论文 LaTeX 模板
%
% File / 文件名称: cqunumerical.bst
% Maintainer / 维护者: Mirage Rahman (何善)
% Email / 电子邮箱: miraj.ai.edu.uk@outlook.com
% WeChat / 微信号: MirageRahman-AI
% GitHub: https://github.com/Miraj-Rahman-AI/CQU-Thesis-LaTeX-Template
%
% Copyright (c) 2026 Mirage Rahman (何善) — Documentation and organization.
% 版权所有 (c) 2026 Mirage Rahman（何善）— 文档及代码整理。
%
% ============================================================================
%
% Numerical bibliography style / 数字编号参考文献格式
%
% Usage in main.tex / 在 main.tex 中使用
%
% \bibliographystyle{cqunumerical}
% \bibliography{ref/refs}
%
% Compilation / 编译顺序
% XeLaTeX -> BibTeX -> XeLaTeX -> XeLaTeX
% ============================================================================


% ============================================================================
% 1. Bibliography Entry Fields / 参考文献字段
% ============================================================================

ENTRY
{
address
author
booktitle
chapter
citedate
doi
eid
edition
editor
editdate
howpublished
institution
isbn
issn
journal
key
language
mark
media
month
note
number
organization
pages
publisher
school
series
title
translator
type
url
volume
year
}
{
lang
}
{
label
extra.label
sort.label
short.list
}


% ============================================================================
% 2. Global Variables and Initialization / 全局变量及初始化
% ============================================================================

% Output states / 输出状态
INTEGERS
{
output.state
before.all
mid.sentence
after.sentence
after.block
}

% Language identifiers / 语言标识符
INTEGERS
{
lang.zh
lang.ja
lang.en
lang.ru
lang.default
}

FUNCTION {init.state.consts}
{
#0 'before.all :=
#1 'mid.sentence :=
#2 'after.sentence :=
#3 'after.block :=

#4 'lang.zh :=
#5 'lang.ja :=
#1 'lang.en :=
#3 'lang.ru :=
#0 'lang.default :=
}

STRINGS { s t }


% ============================================================================
% 3. Debugging Utilities / 调试工具
% ============================================================================

% Display string values / 显示字符串变量
FUNCTION {debug}
{
's :=
duplicate$
"DEBUG: " s * " -> `" *
swap$ * "'" *
top$
}

% Display integer values / 显示整数变量
FUNCTION {debug.int}
{
's :=
duplicate$ int.to.str$
"DEBUG: " s * " == " *
swap$ *
top$
}


% ============================================================================
% 4. Output Formatting / 输出格式
% ============================================================================

% Output nonempty fields / 输出非空字段
FUNCTION {output.nonnull}
{
's :=
output.state mid.sentence =
{ ", " * write$ }
{
output.state after.block =
{
add.period$ write$
newline$
"\newblock " write$
}
{
output.state before.all =
'write$
{ add.period$ " " * write$ }
if$
}
if$
mid.sentence 'output.state :=
}
if$
s
}

% Standard field output / 标准字段输出
FUNCTION {output}
{
duplicate$ empty$
'pop$
'output.nonnull
if$
}

% Output with a custom separator / 使用自定义分隔符输出
FUNCTION {output.after}
{
't :=
duplicate$ empty$
'pop$
{
's :=
output.state mid.sentence =
{ t * write$ }
{
output.state after.block =
{
t * write$
newline$
"\newblock " write$
}
{
output.state before.all =
'write$
{ t * write$ }
if$
}
if$
mid.sentence 'output.state :=
}
if$
s
}
if$
}


% ============================================================================
% 5. Punctuation and Separators / 标点符号及分隔符
% ============================================================================

FUNCTION {punct.colon}
{ ": " }

FUNCTION {punct.slash}
{ "//" }

FUNCTION {punct.space}
{ " " }

% Check required fields / 检查必填字段
FUNCTION {output.check}
{
't :=
duplicate$ empty$
{
pop$
"empty " t * " in " * cite$ * warning$
}
'output.nonnull
if$
}

% Complete a bibliography entry / 完成单条参考文献
FUNCTION {fin.entry}
{
add.period$
write$
newline$
}

% Start a new block / 开始新的内容块
FUNCTION {new.block}
{
output.state before.all =
'skip$
{ after.block 'output.state := }
if$
}

% Start a new sentence / 开始新的句子
FUNCTION {new.sentence}
{
output.state after.block =
'skip$
{
output.state before.all =
'skip$
{ after.sentence 'output.state := }
if$
}
if$
}


% ============================================================================
% 6. Logical Operations / 逻辑运算
% ============================================================================

FUNCTION {not}
{
{ #0 }
{ #1 }
if$
}

FUNCTION {and}
{
'skip$
{ pop$ #0 }
if$
}

FUNCTION {or}
{
{ pop$ #1 }
'skip$
if$
}


% ============================================================================
% 7. Field Validation / 字段检查
% ============================================================================

FUNCTION {new.block.checka}
{
empty$
'skip$
'new.block
if$
}

FUNCTION {new.block.checkb}
{
empty$
swap$ empty$
and
'skip$
'new.block
if$
}

FUNCTION {new.sentence.checka}
{
empty$
'skip$
'new.sentence
if$
}

FUNCTION {new.sentence.checkb}
{
empty$
swap$ empty$
and
'skip$
'new.sentence
if$
}

% Return an empty string for missing fields.
% 缺失字段返回空字符串。

FUNCTION {field.or.null}
{
duplicate$ empty$
{ pop$ "" }
'skip$
if$
}

% Apply emphasis / 设置强调格式
FUNCTION {emphasize}
{
duplicate$ empty$
{ pop$ "" }
{ "\emph{" swap$ * "}" * }
if$
}


% ============================================================================
% 8. Language and Author Formatting / 语言及作者格式
% ============================================================================

% Check whether the reference is Chinese.
% 判断是否为中文参考文献。

FUNCTION {is.in.chinese}
{
lang lang.zh =
}

% Abbreviated author list / 作者省略格式
FUNCTION {format.et.al}
{
is.in.chinese
{ "等" }
{ "et~al." }
if$
}

% Anonymous authors / 佚名作者
FUNCTION {format.anonymous}
{
is.in.chinese
{ "佚名" }
{ "Anon, " year * }
if$
}

INTEGERS { nameptr namesleft numnames }

% Display up to three authors before abbreviation.
% 最多显示三位作者，其余作者使用省略格式。

FUNCTION {format.names}
{
's :=

#1 'nameptr :=

s num.names$ 'numnames :=

numnames 'namesleft :=

{ namesleft #0 > nameptr #4 < and }

{
s nameptr "{vv~}{ll}{ f{ }}{, jj}" format.name$ 't :=

nameptr #1 >

{
namesleft #1 >

{ ", " * t * }

{
t "others" =
{ ", " * format.et.al * }
{ ", " * t * }
if$
}

if$

nameptr #3 = namesleft #1 > and

{ ", " * format.et.al * }

'skip$

if$
}

't

if$

nameptr #1 + 'nameptr :=

namesleft #1 - 'namesleft :=
}

while$
}

% Citation key / 引用键
FUNCTION {format.key}
{
empty$
{ key field.or.null }
{ "" }
if$
}

% Authors / 作者
FUNCTION {format.authors}
{
author empty$
{ "" }
{ author format.names }
if$
}

% Editors / 编辑
FUNCTION {format.editors}
{
editor empty$
{ "" }
{ editor format.names }
if$
}

% Translators / 译者
FUNCTION {format.translators}
{
translator empty$
{ "" }
{
translator format.names
is.in.chinese
{ ",译" * }
'skip$
if$
}
if$
}


% ============================================================================
% 9. Identifiers, URLs, and DOI / 标识符、网址及 DOI
% ============================================================================

% International Standard Book Number / 国际标准书号
FUNCTION {format.isbn}
{
isbn empty$
{ "" }
{ new.block "ISBN " isbn * }
if$
}

% International Standard Serial Number / 国际标准连续出版物号
FUNCTION {format.issn}
{
issn empty$
{ "" }
{ new.block "ISSN " issn * }
if$
}

% Online resource address / 网络资源地址
FUNCTION {format.url}
{
url empty$
{ "" }
{ new.block "\url{" url * "}" * }
if$
}

% Digital Object Identifier / 数字对象唯一标识符
FUNCTION {format.doi}
{
doi empty$
{ "" }
{ new.block "\doi{" doi * "}" * }
if$
}


% ============================================================================
% 10. Titles and Document Types / 标题及文献类型
% ============================================================================

FUNCTION {format.title}
{
title empty$
{ "" }
{ title }
if$
}

% Document type and medium identifiers / 文献类型及载体标识
FUNCTION {format.mark}
{
mark empty$
'skip$
{ pop$ mark }
if$

"[" swap$ *

media empty$
{
url empty$
'skip$
{ "" * }
if$
}
{ "/" * media * }
if$

"]" *
}


% ============================================================================
% 11. Full Author and Editor Names / 作者及编辑完整姓名
% ============================================================================

FUNCTION {format.full.names}
{
's :=

#1 'nameptr :=

s num.names$ 'numnames :=

numnames 'namesleft :=

{ namesleft #0 > }

{
s nameptr "{vv~}{ll}" format.name$ 't :=

nameptr #1 >

{
namesleft #1 >

{ ", " * t * }

{
numnames #2 >
{ "," * }
'skip$
if$

t "others" =
{ " et~al." * }
{ " and " * t * }
if$
}

if$
}

't

if$

nameptr #1 + 'nameptr :=

namesleft #1 - 'namesleft :=
}

while$
}

FUNCTION {author.editor.full}
{
author empty$
{
editor empty$
{ "" }
{ editor format.full.names }
if$
}
{ author format.full.names }
if$
}

FUNCTION {author.full}
{
author empty$
{ "" }
{ author format.full.names }
if$
}

FUNCTION {editor.full}
{
editor empty$
{ "" }
{ editor format.full.names }
if$
}

FUNCTION {make.full.names}
{
type$ "book" =
type$ "inbook" =
or

'author.editor.full

{
type$ "proceedings" =
'editor.full
'author.full
if$
}

if$
}


% ============================================================================
% 12. Bibliography Item Generation / 参考文献条目生成
% ============================================================================

FUNCTION {output.bibitem}
{
newline$

"\bibitem[" write$

label write$

")" make.full.names duplicate$ short.list =

{ pop$ }
{ * }

if$

"]{" * write$

cite$ write$

"}" write$

newline$

""

before.all 'output.state :=
}


% ============================================================================
% 13. Page Ranges and Dates / 页码范围及日期
% ============================================================================

% Normalize page-range dashes / 规范页码连接符
FUNCTION {n.dashify}
{
't :=

""

{ t empty$ not }

{
t #1 #1 substring$ "-" =

{
t #1 #2 substring$ "--" = not

{
"--" *
t #2 global.max$ substring$ 't :=
}

{
{ t #1 #1 substring$ "-" = }

{
"-" *
t #2 global.max$ substring$ 't :=
}

while$
}

if$
}

{
t #1 #1 substring$ *
t #2 global.max$ substring$ 't :=
}

if$
}

while$
}

% Publication date / 出版日期
FUNCTION {format.date}
{
year duplicate$ empty$

{
"empty year in " cite$ * warning$
pop$ ""
}

'skip$

if$

month empty$

'skip$

{
month
" " * swap$ *
}

if$

extra.label *
}

% Modification date / 修改日期
FUNCTION {format.editdate}
{
editdate empty$
{ "" }
{ "(" citedate * ")" * }
if$
}

% Access date / 引用日期
FUNCTION {format.citedate}
{
citedate empty$
{ "" }
{ "[" citedate * "]" * }
if$
}


% ============================================================================
% 14. Spacing and Numerical Validation / 间距及数字检查
% ============================================================================

FUNCTION {tie.or.space.connect}
{
duplicate$ text.length$ #3 <
{ "~" }
{ " " }
if$

swap$ * *
}

% Check mutually exclusive fields / 检查互斥字段
FUNCTION {either.or.check}
{
empty$
'pop$
{
"can't use both " swap$ *
" fields in " * cite$ *
warning$
}
if$
}

% Check a single digit / 检查单个数字
FUNCTION {is.digit}
{
duplicate$ empty$

{ pop$ #0 }

{
chr.to.int$

duplicate$ "0" chr.to.int$ <

{ pop$ #0 }

{
"9" chr.to.int$ >
{ #0 }
{ #1 }
if$
}

if$
}

if$
}

INTEGERS { charptr stringlength }

% Check whether a field is numerical / 判断字段是否为数字
FUNCTION {is.number}
{
's :=

s empty$

{ #0 }

{
s text.length$ 'charptr :=

{
charptr #0 >
s charptr #1 substring$ is.digit
and
}

{
charptr #1 - 'charptr :=
}

while$

charptr not
}

if$
}


% ============================================================================
% 15. Volume and Series Formatting / 卷号及丛书格式
% ============================================================================

% Book volume / 图书卷号
FUNCTION {format.bvolume}
{
volume empty$

{ "" }

{
volume is.number

{
is.in.chinese
{ "第" volume * "卷" * }
{ "volume" volume tie.or.space.connect }
if$
}

{ volume }

if$
}

if$
}

% Book number / 图书册号
FUNCTION {format.number}
{
number empty$

{ "" }

{
number is.number

{
is.in.chinese
{ "第" volume * "册" * }
{ "number" number tie.or.space.connect }
if$
}

{ number }

if$
}

if$
}

% Series number / 丛书编号
FUNCTION {format.number.series}
{
volume empty$

{
number empty$

{ series field.or.null }

{
output.state mid.sentence =
{ "number" }
{ "Number" }
if$

number tie.or.space.connect

series empty$

{
"there's a number but no series in "
cite$ * warning$
}

{ " in " * series * }

if$
}

if$
}

{ "" }

if$
}

% Series, volume, and title / 丛书、卷号及标题
FUNCTION {format.series.volume.title}
{
series empty$

{
title

volume empty$
'skip$
{ ": " * format.bvolume * }
if$
}

{
series

volume empty$

{
number empty$
'skip$
{ ": " * format.number * }
if$
}

{
volume empty$
'skip$
{ ": " * format.bvolume * }
if$
}

if$

"\hspace{1em}" * title *
}

if$
}


% ============================================================================
% 16. Journal and Edition Formatting / 期刊及版本格式
% ============================================================================

% Journal title / 期刊名称
FUNCTION {format.journal}
{
journal

is.in.chinese
'skip$
{ "\ustcjournal{" swap$ * "}" * }
if$
}

% English ordinal suffix / 英文序数词后缀
FUNCTION {num.to.ordinal}
{
duplicate$ text.length$ 'charptr :=

duplicate$ charptr #1 substring$ 's :=

s "1" =

{ "st" * }

{
s "2" =

{ "nd" * }

{
s "3" =
{ "rd" * }
{ "th" * }
if$
}

if$
}

if$
}

% Book edition / 图书版本
FUNCTION {format.edition}
{
edition empty$

{ "" }

{
edition is.number

{
is.in.chinese
{ edition "版" * }
{ edition num.to.ordinal " ed." * }
if$
}

{
edition "t" change.case$

edition "Revised" =

{ "Rev. ed." }

{
edition "Revised edition" =
{ "Rev. ed." }
'skip$
if$
}

if$
}

if$
}

if$
}


% ============================================================================
% 17. Publisher Information / 出版信息
% ============================================================================

% Publication address / 出版地点
FUNCTION {format.address}
{
address empty$
{ "" }
{ address }
if$
}

% Publisher / 出版社
FUNCTION {format.publisher}
{
publisher empty$
{ "" }
{ publisher }
if$
}


% ============================================================================
% 18. Pages, Issues, and Article Numbers / 页码、期号及文章编号
% ============================================================================

INTEGERS { multiresult }

% Detect multiple pages / 判断是否包含多个页码
FUNCTION {multi.page.check}
{
't :=

#0 'multiresult :=

{
multiresult not
t empty$ not
and
}

{
t #1 #1 substring$

duplicate$ "-" =
swap$ duplicate$ "," =
swap$ "+" =

or or

{ #1 'multiresult := }

{ t #2 global.max$ substring$ 't := }

if$
}

while$

multiresult
}

% Page numbers / 页码
FUNCTION {format.pages}
{
pages empty$
{ "" }
{ pages }
if$
}

% Electronic article identifier / 电子文章编号
FUNCTION {format.eid}
{
eid empty$
{ "" }
{ "art." eid tie.or.space.connect }
if$
}

% Volume, issue, and pages / 卷号、期号及页码
FUNCTION {format.vol.num.pages}
{
volume field.or.null

number empty$

'skip$

{
"\penalty0 (" number * ")" * *

volume empty$

{
"there's a number but no volume in "
cite$ * warning$
}

'skip$

if$
}

if$

pages empty$

'skip$

{
duplicate$ empty$

{ pop$ format.pages }

{ ":\penalty0 " * pages n.dashify * }

if$
}

if$
}

% Volume, issue, and article identifier / 卷号、期号及文章编号
FUNCTION {format.vol.num.eid}
{
volume field.or.null

number empty$

'skip$

{
"\penalty0 (" number * ")" * *

volume empty$

{
"there's a number but no volume in "
cite$ * warning$
}

'skip$

if$
}

if$

eid empty$

'skip$

{
duplicate$ empty$

{ pop$ format.eid }

{ ":\penalty0 " * eid * }

if$
}

if$
}

% Chapter and page numbers / 章节及页码
FUNCTION {format.chapter.pages}
{
chapter empty$

'format.pages

{
type empty$
{ "chapter" }
{ type "l" change.case$ }
if$

chapter tie.or.space.connect

pages empty$
'skip$
{ ", " * format.pages * }
if$
}

if$
}

% Edited book title / 编辑图书标题
FUNCTION {format.in.ed.booktitle}
{
booktitle empty$

{ "" }

{
editor empty$

{ "In " booktitle emphasize * }

{
"In " format.editors *
", " * booktitle emphasize *
}

if$
}

if$
}


% ============================================================================
% 19. Entry Validation and Report Types / 文献检查及报告类型
% ============================================================================

% Check empty miscellaneous entries / 检查其他类型的空文献
FUNCTION {empty.misc.check}
{
author empty$
title empty$
howpublished empty$
month empty$
year empty$
note empty$

and and and and and

key empty$ not and

{
"all relevant fields are empty in "
cite$ * warning$
}

'skip$

if$
}

% Thesis type / 学位论文类型
FUNCTION {format.thesis.type}
{
type empty$
'skip$
{
pop$
type "t" change.case$
}
if$
}

% Technical report number / 技术报告编号
FUNCTION {format.tr.number}
{
type empty$
{ "Technical Report" }
'type
if$

number empty$
{ "t" change.case$ }
{ number tie.or.space.connect }
if$
}


% ============================================================================
% 20. Bibliography Cross-References / 参考文献交叉引用
% ============================================================================

% Journal cross-reference / 期刊交叉引用
FUNCTION {format.article.crossref}
{
key empty$

{
journal empty$

{
"need key or journal for "
cite$ * " to crossref " *
crossref * warning$
""
}

{ "In \emph{" journal * "}" * }

if$
}

{ "In " }

if$

" \citet{" * crossref * "}" *
}

% Book cross-reference / 图书交叉引用
FUNCTION {format.book.crossref}
{
volume empty$

{
"empty volume in "
cite$ * "'s crossref of " *
crossref * warning$
"In "
}

{
"Volume" volume tie.or.space.connect
" of " *
}

if$

editor empty$
editor field.or.null author field.or.null =
or

{
key empty$

{
series empty$

{
"need editor, key, or series for "
cite$ * " to crossref " *
crossref * warning$
"" *
}

{ "\emph{" * series * "}" * }

if$
}

'skip$

if$
}

'skip$

if$

" \citet{" * crossref * "}" *
}

% Collection and conference cross-references / 文集及会议交叉引用
FUNCTION {format.incoll.inproc.crossref}
{
editor empty$
editor field.or.null author field.or.null =
or

{
key empty$

{
booktitle empty$

{
"need editor, key, or booktitle for "
cite$ * " to crossref " *
crossref * warning$
""
}

{ "In \emph{" booktitle * "}" * }

if$
}

{ "In " }

if$
}

{ "In " }

if$

" \citet{" * crossref * "}" *
}


% ============================================================================
% 21. Archive References [A] / 档案文献
% ============================================================================

FUNCTION {archive}
{
output.bibitem

format.authors output
author format.key output

new.block
format.series.volume.title "title" output.check
"A" format.mark "" output.after

new.block
format.translators output

new.block
format.edition output

new.sentence
format.address output
format.publisher punct.colon output.after

format.date "year" output.check
format.pages punct.colon output.after

format.citedate "" output.after
format.url output
format.doi output

fin.entry
}


% ============================================================================
% 22. Journal Articles [J] / 期刊论文
% ============================================================================

FUNCTION {article}
{
output.bibitem

format.authors "author" output.check
author format.key output

new.block
format.title "title" output.check

journal empty$

{
"M" format.mark "" output.after

new.block
format.translators output

new.block
format.editors punct.slash output.after

new.block
booktitle "booktitle" output.check

new.block
format.bvolume punct.colon output.after

new.block
format.edition output

new.block
format.address output
format.publisher punct.colon output.after

format.date "year" output.check
format.pages punct.colon output.after
}

{
"J" format.mark "" output.after

new.block
format.journal "journal" output.check

new.block
format.date "year" output.check
format.vol.num.pages output
}

if$

format.citedate "" output.after
format.url output
format.doi output

fin.entry
}


% ============================================================================
% 23. Books and Monographs [M] / 图书及专著
% ============================================================================

FUNCTION {book}
{
output.bibitem

author empty$

{
format.editors "author and editor" output.check
editor format.key output
}

{
format.authors output.nonnull

crossref missing$
{ "author and editor" editor either.or.check }
'skip$
if$
}

if$

new.block
format.series.volume.title "title" output.check
"M" format.mark "" output.after

new.block
format.translators output

new.block
format.edition output

new.sentence
format.address output
format.publisher punct.colon output.after

format.date "year" output.check
format.pages punct.colon output.after

format.citedate "" output.after
format.url output
format.doi output

fin.entry
}


% ============================================================================
% 24. Collections [G] / 汇编及文集
% ============================================================================

FUNCTION {collection}
{
output.bibitem

author empty$

{
format.editors "author and editor" output.check
editor format.key output
}

{
format.authors output.nonnull

crossref missing$
{ "author and editor" editor either.or.check }
'skip$
if$
}

if$

new.block
format.series.volume.title "title" output.check
"G" format.mark "" output.after

new.block
format.translators output

new.block
format.edition output

new.sentence
format.address output
format.publisher punct.colon output.after

format.date "year" output.check
format.pages punct.colon output.after

format.citedate "" output.after
format.url output
format.doi output

fin.entry
}


% ============================================================================
% 25. Databases [DB] / 数据库
% ============================================================================

FUNCTION {database}
{
output.bibitem

format.authors output
author format.key output

new.block
format.series.volume.title "title" output.check
"DB" format.mark "" output.after

new.block
format.date "year" output.check

format.editdate "" output.after
format.citedate "" output.after

format.url output
format.doi output

fin.entry
}


% ============================================================================
% 26. Datasets [DS] / 数据集
% ============================================================================

FUNCTION {dataset}
{
output.bibitem

format.authors output
author format.key output

new.block
format.series.volume.title "title" output.check
"DS" format.mark "" output.after

new.block
format.translators output

new.block
format.edition output

new.sentence
format.address output
format.publisher punct.colon output.after

format.date "year" output.check
format.pages punct.colon output.after

format.editdate "" output.after
format.citedate "" output.after

format.url output
format.doi output

fin.entry
}


% ============================================================================
% 27. Book Chapters / 图书章节
% ============================================================================

FUNCTION {inbook}
{ book }

FUNCTION {incollection}
{ book }


% ============================================================================
% 28. Conference Papers [C] / 会议论文
% ============================================================================

FUNCTION {inproceedings}
{
output.bibitem

format.authors "author" output.check
author format.key output

new.block
format.title "title" output.check

"C" format.mark punct.slash * booktitle * "" output.after

new.sentence

publisher empty$

{
organization empty$
'skip$
{ organization output }
if$
}

{ format.publisher output }

if$

format.date "year" output.check
format.vol.num.pages output

fin.entry
}

FUNCTION {conference}
{ inproceedings }


% ============================================================================
% 29. Technical Manuals / 技术手册
% ============================================================================

FUNCTION {manual}
{
output.bibitem

format.authors output
author format.key output

new.block
format.series.volume.title "title" output.check

organization address new.block.checkb

organization output
format.address output
format.edition output
format.date output
format.url output

new.block
note output

fin.entry
}


% ============================================================================
% 30. Maps [CM] / 地图
% ============================================================================

FUNCTION {map}
{
output.bibitem

format.authors output
author format.key output

new.block
format.series.volume.title "title" output.check
"CM" format.mark "" output.after

new.block
format.translators output

new.block
format.edition output

new.sentence
format.address output
format.publisher punct.colon output.after

format.date "year" output.check
format.pages punct.colon output.after

format.citedate "" output.after
format.url output
format.doi output

fin.entry
}


% ============================================================================
% 31. Master's Theses [D] / 硕士学位论文
% ============================================================================

FUNCTION {mastersthesis}
{
output.bibitem

format.authors output
author format.key output

new.block
format.series.volume.title "title" output.check

"D" format.mark ": [Master]" * "" output.after

new.block
format.translators output

new.block
format.edition output

new.sentence
format.address output

school empty$
{ format.publisher }
{ school }
if$

punct.colon output.after

format.date "year" output.check
format.pages punct.colon output.after

format.citedate "" output.after
format.url output
format.doi output

fin.entry
}


% ============================================================================
% 32. Miscellaneous References [EB] / 其他电子文献
% ============================================================================

FUNCTION {misc}
{
output.bibitem

format.authors output
author format.key output

new.block
format.series.volume.title "title" output.check
"EB" format.mark "" output.after

new.block
format.translators output

new.block
format.edition output

new.sentence
format.address output
format.publisher punct.colon output.after

format.date "year" output.check
format.pages punct.colon output.after

format.citedate "" output.after
format.url output
format.doi output

fin.entry
}


% ============================================================================
% 33. Newspaper Articles [N] / 报纸文章
% ============================================================================

FUNCTION {newspaper}
{
output.bibitem

format.authors "author" output.check
author format.key output

new.block
format.title "title" output.check
"N" format.mark "" output.after

new.block
journal "journal" output.check

new.block
format.date "year" output.check
format.vol.num.pages output

format.citedate "" output.after
format.url output
format.doi output

fin.entry
}


% ============================================================================
% 34. Patents [P] / 专利文献
% ============================================================================

FUNCTION {patent}
{
output.bibitem

format.authors output
author format.key output

new.block
format.title "title" output.check
"P" format.mark "" output.after

new.block
format.date "year" output.check

format.citedate "" output.after
format.url output
format.doi output

fin.entry
}


% ============================================================================
% 35. Doctoral Dissertations [D] / 博士学位论文
% ============================================================================

FUNCTION {phdthesis}
{
output.bibitem

format.authors output
author format.key output

new.block
format.series.volume.title "title" output.check

"D" format.mark "" * "" output.after

% Optional doctoral degree label / 可选博士学位标识
% "D" format.mark ": [PhD]" * "" output.after

new.block
format.translators output

new.block
format.edition output

new.sentence
format.address output

school empty$
{ format.publisher }
{ school }
if$

punct.colon output.after

format.date "year" output.check
format.pages punct.colon output.after

format.citedate "" output.after
format.url output
format.doi output

fin.entry
}


% ============================================================================
% 36. Conference Proceedings [C] / 会议论文集
% ============================================================================

FUNCTION {proceedings}
{
output.bibitem

format.editors output
editor format.key output

new.block
format.series.volume.title "title" output.check
"C" format.mark "" output.after

new.block
format.translators output

new.block
format.edition output

new.sentence
format.address output

publisher empty$
{ organization }
{ format.publisher }
if$

punct.colon output.after

format.date "year" output.check
format.pages punct.colon output.after

format.citedate "" output.after
format.url output
format.doi output

fin.entry
}


% ============================================================================
% 37. Computer Programs [CP] / 计算机程序
% ============================================================================

FUNCTION {program}
{
output.bibitem

format.authors output
author format.key output

new.block
format.series.volume.title "title" output.check
"CP" format.mark "" output.after

new.block
format.date "year" output.check

format.editdate "" output.after
format.citedate "" output.after

format.url output
format.doi output

fin.entry
}


% ============================================================================
% 38. Standards [S] / 标准文献
% ============================================================================

FUNCTION {standard}
{
output.bibitem

format.authors output
author format.key output

new.block
format.series.volume.title "title" output.check
"S" format.mark "" output.after

new.block
format.translators output

new.block
format.edition output

new.sentence
format.address output
format.publisher punct.colon output.after

format.date "year" output.check
format.pages punct.colon output.after

format.citedate "" output.after
format.url output
format.doi output

fin.entry
}


% ============================================================================
% 39. Technical Reports [R] / 技术报告
% ============================================================================

FUNCTION {techreport}
{
output.bibitem

author empty$

{
institution output
institution format.key output
}

{
format.authors output
author format.key output
}

if$

new.block
format.series.volume.title "title" output.check
"R" format.mark "" output.after

new.block
format.translators output

new.block
format.edition output

new.sentence
format.address output
format.publisher punct.colon output.after

format.date "year" output.check
format.pages punct.colon output.after

format.editdate "" output.after
format.citedate "" output.after

format.url output
format.doi output

fin.entry
}


% ============================================================================
% 40. Unpublished Manuscripts / 未发表文献
% ============================================================================

FUNCTION {unpublished}
{
output.bibitem

format.authors "author" output.check
author format.key output

new.block
format.title "title" output.check

new.block
note "note" output.check

format.date output
format.url output

fin.entry
}

% Default reference type / 默认文献类型
FUNCTION {default.type}
{ misc }


% ============================================================================
% 41. Month Abbreviations / 月份缩写
% ============================================================================

MACRO {jan} {"January"}
MACRO {feb} {"February"}
MACRO {mar} {"March"}
MACRO {apr} {"April"}
MACRO {may} {"May"}
MACRO {jun} {"June"}
MACRO {jul} {"July"}
MACRO {aug} {"August"}
MACRO {sep} {"September"}
MACRO {oct} {"October"}
MACRO {nov} {"November"}
MACRO {dec} {"December"}


% ============================================================================
% 42. Journal Abbreviations / 期刊缩写
% ============================================================================

MACRO {acmcs} {"ACM Computing Surveys"}

MACRO {acta} {"Acta Informatica"}

MACRO {cacm} {"Communications of the ACM"}

MACRO {ibmjrd} {"IBM Journal of Research and Development"}

MACRO {ibmsj} {"IBM Systems Journal"}

MACRO {ieeese} {"IEEE Transactions on Software Engineering"}

MACRO {ieeetc} {"IEEE Transactions on Computers"}

MACRO {ieeetcad}
{"IEEE Transactions on Computer-Aided Design of Integrated Circuits"}

MACRO {ipl} {"Information Processing Letters"}

MACRO {jacm} {"Journal of the ACM"}

MACRO {jcss} {"Journal of Computer and System Sciences"}

MACRO {scp} {"Science of Computer Programming"}

MACRO {sicomp} {"SIAM Journal on Computing"}

MACRO {tocs} {"ACM Transactions on Computer Systems"}

MACRO {tods} {"ACM Transactions on Database Systems"}

MACRO {tog} {"ACM Transactions on Graphics"}

MACRO {toms} {"ACM Transactions on Mathematical Software"}

MACRO {toois} {"ACM Transactions on Office Information Systems"}

MACRO {toplas} {"ACM Transactions on Programming Languages and Systems"}

MACRO {tcs} {"Theoretical Computer Science"}


% ============================================================================
% 43. Read Bibliography Database / 读取参考文献数据库
% ============================================================================

READ

EXECUTE {init.state.consts}


% ============================================================================
% 44. Language Detection / 文献语言识别
% ============================================================================

INTEGERS { ascii }

% Character-based language detection / 基于字符的语言识别
FUNCTION {char.lang}
{
chr.to.int$ 'ascii :=

ascii #31 > ascii #128 < and

{ lang.en }

{
ascii #227 > ascii #234 < and

{ lang.zh }

{
ascii #227 =
{ lang.ja }
{ lang.default }
if$
}

if$
}

if$
}

% Use the language field or inspect the author and title.
% 使用语言字段或根据作者及标题识别语言。

FUNCTION {set.language}
{
language empty$

{
lang.default 'lang :=

author field.or.null
title field.or.null *
's :=

s empty$

'skip$

{
#1 'charptr :=

s text.length$ #1 + 'stringlength :=

{ charptr stringlength < }

{
s charptr #1 substring$ char.lang

duplicate$ #3 >
{ charptr #2 + 'charptr := }
'skip$
if$

duplicate$ lang >
{ 'lang := }
'pop$
if$

charptr #1 + 'charptr :=
}

while$
}

if$
}

{
language "en" =

{ lang.en }

{
language "zh" =

{ lang.zh }

{
language "ja" =
{ lang.ja }
{ lang.default }
if$
}

if$
}

if$

'lang :=
}

if$
}


% ============================================================================
% 45. Sorting Utilities / 排序工具
% ============================================================================

FUNCTION {sortify}
{
purify$
"l" change.case$
}

INTEGERS { len }

FUNCTION {chop.word}
{
's :=
'len :=

s #1 len substring$ =

{ s len #1 + global.max$ substring$ }

's

if$
}


% ============================================================================
% 46. Citation Label Generation / 引用标签生成
% ============================================================================

% Short author names / 作者简称
FUNCTION {format.lab.names}
{
's :=

s #1 "{vv~}{ll}" format.name$

s num.names$ #1 >

{ ", " * format.et.al * }

'skip$

if$
}

% Author or citation key / 作者或引用键
FUNCTION {author.key.label}
{
author empty$

{
key empty$
{ cite$ #1 #3 substring$ }
'key
if$
}

{ author format.lab.names }

if$
}

% Author, editor, or citation key / 作者、编辑或引用键
FUNCTION {author.editor.key.label}
{
author empty$

{
editor empty$

{
key empty$
{ cite$ #1 #3 substring$ }
'key
if$
}

{ editor format.lab.names }

if$
}

{ author format.lab.names }

if$
}

% Author or organization / 作者或机构
FUNCTION {author.key.organization.label}
{
author empty$

{
key empty$

{
organization empty$

{ cite$ #1 #3 substring$ }

{ "The " #4 organization chop.word #3 text.prefix$ }

if$
}

'key

if$
}

{ author format.lab.names }

if$
}

% Editor or organization / 编辑或机构
FUNCTION {editor.key.organization.label}
{
editor empty$

{
key empty$

{
organization empty$

{ cite$ #1 #3 substring$ }

{ "The " #4 organization chop.word #3 text.prefix$ }

if$
}

'key

if$
}

{ editor format.lab.names }

if$
}


% ============================================================================
% 47. Short Author Lists and Labels / 作者简称及标签
% ============================================================================

FUNCTION {calc.short.authors}
{
type$ "book" =
type$ "inbook" =
or

'author.editor.key.label

{
type$ "proceedings" =

'editor.key.organization.label

{
type$ "manual" =
'author.key.organization.label
'author.key.label
if$
}

if$
}

if$

'short.list :=
}

FUNCTION {calc.label}
{
calc.short.authors

short.list
"(" *

year duplicate$ empty$

short.list key field.or.null = or

{ pop$ "" }

'skip$

if$

*

'label :=
}


% ============================================================================
% 48. Citation Sequence and Initial Sorting / 引用顺序及初始排序
% ============================================================================

INTEGERS { seq.num }

FUNCTION {init.seq}
{
#0 'seq.num :=
}

EXECUTE {init.seq}

% Convert integers to fixed-width strings.
% 将整数转换为固定长度字符串。

FUNCTION {int.to.fix}
{
"000000000" swap$ int.to.str$ *
#-1 #10 substring$
}

% Generate sorting keys / 生成排序键
FUNCTION {presort}
{
set.language

calc.label

label sortify

"    " *

seq.num #1 + 'seq.num :=

seq.num int.to.fix

'sort.label :=

sort.label *

#1 entry.max$ substring$

'sort.key$ :=
}

ITERATE {presort}

SORT


% ============================================================================
% 49. Duplicate Label Handling / 重复标签处理
% ============================================================================

STRINGS
{
longest.label
last.label
next.extra
}

INTEGERS
{
longest.label.width
last.extra.num
number.label
}

% Initialize label counters / 初始化标签计数器
FUNCTION {initialize.longest.label}
{
"" 'longest.label :=

#0 int.to.chr$ 'last.label :=

"" 'next.extra :=

#0 'longest.label.width :=
#0 'last.extra.num :=
#0 'number.label :=
}

% Forward pass / 正向处理
FUNCTION {forward.pass}
{
last.label label =

{
last.extra.num #1 + 'last.extra.num :=

last.extra.num int.to.chr$ 'extra.label :=
}

{
"a" chr.to.int$ 'last.extra.num :=

"" 'extra.label :=

label 'last.label :=
}

if$

number.label #1 + 'number.label :=
}

% Reverse pass / 反向处理
FUNCTION {reverse.pass}
{
next.extra "b" =

{ "a" 'extra.label := }

'skip$

if$

extra.label 'next.extra :=

extra.label

duplicate$ empty$

'skip$

{ "{\natexlab{" swap$ * "}}" * }

if$

'extra.label :=

label extra.label * 'label :=
}

EXECUTE {initialize.longest.label}

ITERATE {forward.pass}

REVERSE {reverse.pass}


% ============================================================================
% 50. Final Bibliography Sorting / 参考文献最终排序
% ============================================================================

% Restore the original citation sequence.
% 恢复原始引用顺序。

FUNCTION {bib.sort.order}
{
sort.label 'sort.key$ :=
}

ITERATE {bib.sort.order}

SORT


% ============================================================================
% 51. Bibliography Output / 参考文献输出
% ============================================================================

% Generate the bibliography environment and supporting commands.
% 生成参考文献环境及相关辅助命令。

FUNCTION {begin.bib}
{
preamble$ empty$

'skip$

{ preamble$ write$ newline$ }

if$

"\bibpunct{[}{]}{,}{s}{,}{,}"
write$ newline$

"\begin{thebibliography}{" number.label int.to.str$ * "}" *
write$ newline$

"\ifx\ustcjournal\undefined\newcommand\ustcjournal{\relax}\fi"
write$ newline$

"\providecommand{\natexlab}[1]{#1}"
write$ newline$

"\providecommand{\url}[1]{\texttt{#1}}"
write$ newline$

"\expandafter\ifx\csname urlstyle\endcsname\relax"
write$ newline$

"  \providecommand{\doi}[1]{DOI: #1}\else"
write$ newline$

"  \providecommand{\doi}{DOI: \begingroup \urlstyle{rm}\Url}\fi"
write$ newline$
}

% Start the bibliography / 开始参考文献
EXECUTE {begin.bib}

% Process all bibliography entries / 处理所有参考文献
ITERATE {call.type$}

% Close the bibliography environment / 结束参考文献环境
FUNCTION {end.bib}
{
newline$

"\end{thebibliography}" write$

newline$
}

EXECUTE {end.bib}


% ============================================================================
% End of File / 文件结束
% ============================================================================