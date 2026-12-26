% !Mode:: "TeX:UTF-8"
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{sysuthesis}[2026/12/26 v1.0 SYSU MBA thesis]
\RequirePackage{iftex}
\RequireXeTeX
\LoadClass[a4paper,openany,UTF8,zihao=-4,fontset=fandol]{ctexbook}
\newcommand{\sysuthesis}{\textsc{SysuThesis}}

\ctexset{%
  chapter={%
    name={第,章},
    format={\zihao{-2}\heiti\bfseries\centering\vspace{0em}},
    fixskip=true,
    number = \arabic{chapter},
    },
  section={%
    indent=2\ccwd,
    format={\zihao{-3}\songti\bfseries\raggedright},
    fixskip=true,
      },
  subsection={%
    format={\hspace{0em}\zihao{4}\songti \bfseries\raggedright},
    fixskip=true,
    },
  subsubsection={%
    format={\zihao{-4}\songti\raggedright},
    fixskip=true,
    },
  appendixname=附录,
  contentsname={目\hspace{\ccwd}录},
  listfigurename=插图索引,
  listtablename=表格索引,
  figurename=图,
  tablename=表,
  bibname=参考文献,
  indexname=索引,
}

\RequirePackage{geometry}
\geometry{left=3.17cm,right=3.17cm,top=2.54cm,bottom=2.54cm}
\pagestyle{plain}

\newcommand\ctitle[1]{\def\SYSU@value@ctitle{#1}}  %中文标题
\newcommand\etitle[1]{\def\SYSU@value@etitle{#1}}   %英文标题
\newcommand\cauthor[1]{\def\SYSU@value@cauthor{#1}}  %作者中文名
\newcommand\eauthor[1]{\def\SYSU@value@eauthor{#1}}  %作者英文名
\newcommand\cdegree[1]{\def\SYSU@value@cdegree{#1}}  %专业中文名
\newcommand\edegree[1]{\def\SYSU@value@edegree{#1}}  %专业英文名
\newcommand\csupervisor[1]{\def\SYSU@value@csupervisor{#1}}  %导师中文名
\newcommand\esupervisor[1]{\def\SYSU@value@esupervisor{#1}}  %导师英文名
\newcommand\cassupervisor[1]{\def\SYSU@value@cassupervisor{#1}}  %第二导师中文名
\newcommand\eassupervisor[1]{\def\SYSU@value@eassupervisor{#1}}  %第二导师英文名

\setlength\textfloatsep{10pt}%浮动体出现在页首或者页底时，浮动体与下方或者上方文字之间的距离
\setlength\abovecaptionskip{6pt}%图表标题上方的空白距离
\setlength\belowcaptionskip{6pt}%图表标题下方的空白距离
\setlength\arrayrulewidth{1pt}%列表线宽1pt
\newlength\savedwidth
\newcommand\whline{%定义粗线命令\whline，宽2pt
    \noalign{\global\savedwidth\arrayrulewidth\global\arrayrulewidth 1.2pt}
    \hline
    \noalign{\global\arrayrulewidth\savedwidth}}
\renewcommand{\arraystretch}{1.5}%表格行距

% TeX Live 自带字体
\IfFontExistsTF{TeX Gyre Termes}{\setmainfont{TeX Gyre Termes}}{\setmainfont{Latin Modern Roman}}
\RequirePackage{setspace}
\linespread{1.5}
\RequirePackage{graphicx}
\RequirePackage{pdfpages}
\graphicspath{{figs/}}
\RequirePackage{amsmath,amssymb,booktabs,multirow}
\RequirePackage[font=normalsize,labelsep=space]{caption}
\DeclareCaptionFont{sysu}{\heiti\zihao{-4}}
\captionsetup{font=sysu}
\renewcommand{\thefigure}{\thechapter-\arabic{figure}}
\renewcommand{\thetable}{\thechapter-\arabic{table}}
\renewcommand{\theequation}{\thechapter-\arabic{equation}}

\RequirePackage[backend=biber,style=gb7714-2015,sorting=none]{biblatex}
\newcommand{\ucite}[1]{\cite{#1}}
\newcommand{\mycite}[1]{（\citeauthor{#1}，\citeyear{#1}）}
\RequirePackage{xcolor}
\RequirePackage[hidelinks]{hyperref}

%目录样式的设置
\RequirePackage{titletoc}
\setcounter{tocdepth}{1}

\titlecontents{chapter}
[0em] {\color{black}\zihao{-4}\heiti\bfseries\addvspace{0.5ex}}
{\thecontentslabel\hspace*{0.5em}} {}
{\titlerule*[0.4pc]{.}\contentspage}

\titlecontents{section}
[2em] {\color{black}\zihao{-4}\heiti\addvspace{0.5ex}}
{\thecontentslabel\hspace*{0.5em}} {}
{\titlerule*[0.4pc]{.}\contentspage}

% 校方封面单独印制。保留旧命令名以兼容已有论文。
\newcommand{\sysumakemetadata}{%
  \hypersetup{pdftitle={\SYSU@value@ctitle},pdfauthor={\SYSU@value@cauthor}}%
}

\newcommand{\sysumakecover}{%
  \begin{titlepage}
    \vspace*{1cm}
    \begin{center}
      {\zihao{-2}\heiti{~\SYSU@value@ctitle~}\\{~\SYSU@value@etitle~}}\\[2cm]
    \end{center}
    {\zihao{-3}\songti
      专业名称：{~\SYSU@value@cdegree~}\\[5mm]
      申\hspace{0.5em}请\hspace{0.5em}人：{~\SYSU@value@cauthor~}\\[5mm]
      导\qquad 师：{~\SYSU@value@csupervisor~} {~\SYSU@value@cassupervisor~}\\[3cm]
      论文答辩委员会\\[15mm]
      主席：\\[15mm]
      成员：
    }
  \end{titlepage}
  \pagestyle{empty}
  \cleardoublepage %%空一页，即扉页背面不打印
}

\newcommand{\sysumaketitlepage}{\sysumakecover}

%中文标题 摘要用

\newcommand{\maketitleofchinese}{%
  \phantomsection\addcontentsline{toc}{chapter}{摘要}
  \begin{center}\zihao{3}{\heiti\textbf{~\SYSU@value@ctitle~}}\end{center}\par
  \zihao{4}
  \hspace{7em}专\qquad 业：{~\SYSU@value@cdegree~}\par
  \hspace{7em}硕\hspace{0.5em}士\hspace{0.5em}生：{~\SYSU@value@cauthor~}\par
  \hspace{7em}指导教师：{~\SYSU@value@csupervisor~}\par
  \ifx\SYSU@value@cassupervisor\@empty\else
    \hspace{12em}{~\SYSU@value@cassupervisor~}\par
  \fi
}

%英文标题 摘要用

\newcommand{\maketitleofenglish}{%
  \phantomsection\addcontentsline{toc}{chapter}{ABSTRACT}
  \begin{center}\zihao{3}\textbf{~\SYSU@value@etitle~}\end{center}\par
  \zihao{4}
  \hspace{6em}Major: {~\SYSU@value@edegree~}\par
  \hspace{6em}Name: {~\SYSU@value@eauthor~}\par
  \hspace{6em}Supervisor: {~\SYSU@value@esupervisor}\par
  \ifx\SYSU@value@eassupervisor\@empty\else
    \hspace{11.3em}{~\SYSU@value@eassupervisor~}\par
  \fi
}

%中文摘要
\newcommand{\abstractofchinese}[2]{
\vspace{0.5em}
\begin{center}
{\zihao{-2}\heiti\textbf{摘\hspace{\ccwd}要}}
\end{center}\par
\vspace{0.5em}
\zihao{-4}{#1}\par
\vspace*{1em}
\textbf{关键词}：{#2}
}

%英文摘要
\newcommand{\abstractofenglish}[2]{
\vspace{0.5em}
\begin{center}
\zihao{-2}\textbf{ABSTRACT}
\end{center}\par
\vspace{0.5em}
\zihao{-4}{#1}\par
\vspace{0.5em}
\textbf{Keywords: }{#2}
}

%插入目录
\newcommand{\mytableofcontents}{%
\tableofcontents

\newpage
}

% 参考文献
\renewcommand{\bibfont}{\zihao{-4}}
\addbibresource{body/refs.bib}
\newcommand{\mybibliography}{%
  \printbibliography[heading=bibintoc,title=参考文献]%
}

% 默认参数

\def\SYSU@value@ctitle{中文标题}  %中文标题
\def\SYSU@value@etitle{title in english}   %英文标题
\def\SYSU@value@cdegree{专业中文名}  %专业中文名
\def\SYSU@value@edegree{degree in english}  %专业英文名
\def\SYSU@value@cauthor{}  %作者中文名
\def\SYSU@value@eauthor{}  %作者英文名
\def\SYSU@value@csupervisor{}  %导师中文名及职称
\def\SYSU@value@esupervisor{}  %导师英文名及职称
\def\SYSU@value@cassupervisor{}  %第二导师中文名及职称
\def\SYSU@value@eassupervisor{}  %第二导师英文名及职称

\endinput
