\NeedsTeXFormat{LaTeX2e}[2020-10-01]
\ProvidesClass{haustthesis}[2026/12/27 HAUST undergraduate thesis]
\newif\ifHAUSTfast
\DeclareOption{fast}{\HAUSTfasttrue}
\ProcessOptions\relax
\LoadClass[a4paper,12pt,twoside]{article}
\RequirePackage{iftex}
\RequireXeTeX
\RequirePackage{etoolbox}

% ==================== 全局格式 ====================
%1-用A4规格纸输出，页面设置上、下页边距2.54厘米，左、右页边距2.5厘米，装订线1厘米，装订线位置：靠左(由于装订线问题导致看起来奇偶数页两侧页边距不均等)。
%2-文档网格：字符数每行33，间距12.9磅，行：每页31，间距22.5磅
%3-页码从前言开始按阿拉伯数字连续编排，编排为“1,2,3……”。中、英文摘要、目录部分用罗马数字（Ⅰ、Ⅱ、Ⅲ……）单独编排。Times New Roman五号,页面底端居中。

% ==================== 宏包导入 ====================
% 中文支持
\RequirePackage[UTF8,zihao=-4]{ctex}
% 页面设置
\RequirePackage[top=2.54cm, bottom=2.54cm, left=2.5cm, right=2.5cm, bindingoffset=1cm, headheight=16pt]{geometry}
% 页眉页脚
\RequirePackage{fancyhdr}
% 字体设置
\RequirePackage{fontspec}
% 数学公式
\RequirePackage{amsmath, amssymb}
% 图表支持
\RequirePackage{graphicx}
\RequirePackage{float}
\RequirePackage{capt-of}
\RequirePackage{array}
\RequirePackage{longtable}
\RequirePackage{booktabs}  % 三线表支持
\RequirePackage{caption}
% TikZ 绘图
\ifHAUSTfast\else
\RequirePackage{tikz}
\usetikzlibrary{positioning, shapes, arrows.meta, fit, backgrounds, calc, shadows}
\tikzstyle{boxstyle}=[draw, thick, rectangle, rounded corners=3pt, inner sep=6pt, font=\xiaowuhao, align=center, drop shadow={shadow xshift=0.5pt, shadow yshift=-0.5pt, opacity=0.1}]
\tikzstyle{arrowstyle}=[-{Stealth[scale=1.2]}, thick]
\tikzstyle{labelstyle}=[font=\xiaowuhao\songti]
\tikzstyle{layerstyle}=[draw, dashed, thick, inner sep=8pt, rounded corners=5pt, fill=black!2]
\tikzstyle{stagestyle}=[font=\liuhao\songti, text=black!55!black]
\tikzset{startend/.style={draw, thick, circle, minimum size=0.6cm, font=\liuhao\bfseries}}
\tikzset{diamondnode/.style={draw, thick, diamond, aspect=1.6, inner sep=3pt, font=\liuhao}}
\fi
% 参考文献（使用 biblatex，不加载 natbib）
% 超链接
\RequirePackage[hidelinks,hypertexnames=false]{hyperref}
% PDF页面插入（用于封面）
\RequirePackage{pdfpages}
% 微排版优化（避免长单词超出边界等问题）
\RequirePackage[expansion=false,nopatch=footnote]{microtype}
% 标题格式
\RequirePackage{titlesec}
\RequirePackage{titletoc}
% 行距设置
\RequirePackage{setspace}
% 缩进设置
\RequirePackage{indentfirst}
% 列表
\RequirePackage{enumitem}
% 彩色文本
\RequirePackage{xcolor}
% 代码环境
\RequirePackage{listings}
% 多栏
\RequirePackage{multicol}

% ==================== 字体设置 ====================
% 由 ctex 按平台设置中文字体，避免重复载入整套 CJK 字体。
\IfFontExistsTF{Times New Roman}{\setmainfont{Times New Roman}}{%
  \IfFontExistsTF{TeX Gyre Termes}{\setmainfont{TeX Gyre Termes}}{}}
\IfFontExistsTF{Arial}{\setsansfont{Arial}}{%
  \IfFontExistsTF{TeX Gyre Heros}{\setsansfont{TeX Gyre Heros}}{}}

% ==================== 页面格式设置 ====================
% 文档网格：字符间距12.9磅（小四号12pt + 0.9pt），行距22.5磅
\xeCJKsetup{CJKglue={\hskip 0.9pt plus 0.5pt minus 0.35pt}}
\setlength{\parindent}{2em}

% ==================== 页眉页脚设置 ====================
\pagestyle{fancy}
\fancyhf{}
\fancyhead[CO]{\xiaowuhao\songti 河南科技大学毕业设计说明书（论文）}
\fancyhead[CE]{\xiaowuhao\songti\ThesisHeader}
\fancyfoot[C]{\wuhao\rmfamily\thepage}
\renewcommand{\headrulewidth}{0.4pt}
\renewcommand{\footrulewidth}{0pt}

% ==================== 标题格式设置 ====================
% 按照要求：第*章标题三号黑体居中
\titleformat{\section}
{\centering\sanhao\heiti}
{\thesection}{1em}{}

% 节标题：四号黑体左起，段前段后0.5行
\titleformat{\subsection}
{\sihao\heiti}
{\thesubsection}{1em}{}
\titlespacing*{\subsection}{0pt}{0.5\baselineskip}{0.5\baselineskip}

% 小节标题：小四号宋体左起
\titleformat{\subsubsection}
{\xiaosihao\songti}
{\thesubsubsection}{1em}{}
\titlespacing*{\subsubsection}{0pt}{0.5\baselineskip}{0.5\baselineskip}

% 设置标题编号格式
\renewcommand{\thesection}{第\arabic{section}章}
\renewcommand{\thesubsection}{\S\arabic{section}.\arabic{subsection}}
\renewcommand{\thesubsubsection}{\S\arabic{section}.\arabic{subsection}.\arabic{subsubsection}}

% 设置目录标题
\renewcommand{\contentsname}{\centerline{\sanhao\heiti 目\quad 录}}

% ==================== 目录格式 ====================
% 目录内容：宋体小四号，前导符为短实线（使用 \titlerule* 标准方法）
% 逐级缩进：一级左对齐，二级缩进0.25字符，三级缩进1.5字符(实现上采用0.5厘米、1厘米)
% 标签左对齐，使无编号条目（前言/结论/致谢/附录）与"第"字对齐
\titlecontents{section}[0em]{\xiaosihao\songti}
{\makebox[3.5em][l]{\thecontentslabel}}{}{\titlerule*[0.35em]{-}\contentspage}

\titlecontents{subsection}[0.5cm]{\xiaosihao\songti}
{\makebox[2.5em][l]{\thecontentslabel}}{\hspace*{2.5em}}{\titlerule*[0.35em]{-}\contentspage}

\titlecontents{subsubsection}[1cm]{\xiaosihao\songti}
{\makebox[3.5em][l]{\thecontentslabel}}{\hspace*{3.5em}}{\titlerule*[0.35em]{-}\contentspage}

% ==================== 自定义命令 ====================
% 定义各种字号（按照中文字号标准）
\newcommand{\xiaosan}{\fontsize{15pt}{18pt}\selectfont}
\newcommand{\chuhao}{\fontsize{42pt}{46pt}\selectfont}
\newcommand{\xiaochuhao}{\fontsize{36pt}{40pt}\selectfont}
\newcommand{\yihao}{\fontsize{28pt}{32pt}\selectfont}
\newcommand{\erhao}{\fontsize{21pt}{24pt}\selectfont}
\newcommand{\xiaoerhao}{\fontsize{18pt}{20pt}\selectfont}
\newcommand{\sanhao}{\fontsize{15.75pt}{18pt}\selectfont}
\newcommand{\sihao}{\fontsize{14pt}{16pt}\selectfont}
\newcommand{\xiaosihao}{\fontsize{12pt}{14pt}\selectfont}
\newcommand{\wuhao}{\fontsize{10.5pt}{12pt}\selectfont}
\newcommand{\xiaowuhao}{\fontsize{9pt}{11pt}\selectfont}
\newcommand{\liuhao}{\fontsize{7.875pt}{9pt}\selectfont}

% 中英文字体快捷命令 - 由 ctex 宏包提供
% \songti, \heiti, \kaishu, \fangsong 已由 ctex 自动定义

% 论文信息
\date{}
\newif\ifUsePDFCover
\newcommand{\ThesisTitle}{\TitleFirst\TitleSecond}
\newcommand{\ThesisHeader}{\ThesisTitle}
\newcommand{\ThesisDisplayTitle}{\TitleFirst\ifdefempty{\TitleSecond}{}{\\\TitleSecond}}
\AtBeginDocument{\hypersetup{pdftitle={\ThesisTitle},pdfauthor={\StudentName}}}

% ==================== 图表标题格式 ====================
\DeclareCaptionFont{capkaishu}{\kaishu\wuhao}
\captionsetup[figure]{labelformat=default, labelsep=space, font=capkaishu}
\captionsetup[table]{labelformat=default, labelsep=space, font=capkaishu}
\renewcommand{\figurename}{图}
\renewcommand{\tablename}{表}

% 图表编号按章: 图X-Y, 表X-Y
\RequirePackage{chngcntr}
\counterwithin{figure}{section}
\counterwithin{table}{section}
\renewcommand{\thefigure}{\arabic{section}-\arabic{figure}}
\renewcommand{\thetable}{\arabic{section}-\arabic{table}}

% 公式编号按章
\counterwithin{equation}{section}
\renewcommand{\theequation}{\arabic{section}-\arabic{equation}}

% ==================== 参考文献设置 ====================
\newcommand{\HAUSTbibheading}{%
  \phantomsection
  \addcontentsline{toc}{section}{参考文献}%
  \begin{center}
    {\sanhao\heiti 参考文献}
  \end{center}
}
\ifHAUSTfast
  % 快速模式仍读取 references.bib，由 BibTeX 处理文献。
  \patchcmd{\thebibliography}{\section*{\refname}}{\HAUSTbibheading}{}{}%
  \newcommand{\printbibliography}{\bibliographystyle{IEEEtran}\bibliography{references}}
\else
  \RequirePackage[style=ieee, backend=biber]{biblatex}
  \addbibresource{references.bib}
  \defbibheading{bibliography}{\HAUSTbibheading}
\fi

% 引文采用方括号上标形式（如 [1]）
\RequirePackage{letltxmacro}
\LetLtxMacro{\origcite}{\cite}
\renewcommand{\cite}[1]{\textsuperscript{\origcite{#1}}}

% ==================== 代码环境 ====================
\lstset{
    basicstyle=\xiaowuhao\ttfamily,
    numbers=left,
    numberstyle=\tiny,
    frame=single,
    breaklines=true,
    columns=flexible,
    showstringspaces=false
}

\endinput
