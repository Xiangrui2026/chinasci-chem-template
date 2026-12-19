% SPDX-License-Identifier: MIT
% Unofficial typesetting class inspired by the 2018 Chinese chemistry manuscript form.
\NeedsTeXFormat{LaTeX2e}[2021-06-01]
\ProvidesClass{chinasci-chem}[2026/12/20 v1.0 Chinese chemistry review]
\LoadClass[UTF8,a4paper,heading=true,scheme=plain,zihao=5]{ctexart}
\RequirePackage[left=20mm,right=20mm,top=31mm,bottom=34mm]{geometry}
\RequirePackage{fix-cm,amsfonts}
\RequirePackage{graphicx,xcolor,amsmath,booktabs,tabularx,multicol,eso-pic,lastpage}
\RequirePackage{cite}
\RequirePackage[unicode,hidelinks]{hyperref}
\IfFontExistsTF{Times New Roman}{\setmainfont{Times New Roman}}{\setmainfont{TeX Gyre Termes}}
\IfFontExistsTF{Arial}{\setsansfont{Arial}}{\setsansfont{TeX Gyre Heros}}
\IfFontExistsTF{STZhongsong}{\newCJKfontfamily\ChemTitleFont{STZhongsong}}{\newcommand\ChemTitleFont{\heiti}}
\IfFontExistsTF{FangSong}{\newCJKfontfamily\ChemAbstractFont{FangSong}}{\newcommand\ChemAbstractFont{\songti}}
\linespread{1}
\setlength\columnsep{7mm}
\setlength\parindent{2em}
\setlength\parskip{0pt}
\setlength\multicolsep{4bp}
\setlength\emergencystretch{1.2em}
\pagestyle{empty}
\raggedbottom
\newcommand\ChemSize[2]{\fontsize{#1bp}{#2bp}\selectfont}
\ctexset{section={format=\raggedright\ChemTitleFont\ChemSize{12}{17},aftername=\quad,beforeskip=10bp,afterskip=6bp,afterindent=true},
 subsection={format=\raggedright\ChemTitleFont\ChemSize{10.5}{15},aftername=\quad,beforeskip=7bp,afterskip=4bp,afterindent=true}}
\newcommand\ChemJournal{中国科学: 化学}
\newcommand\ChemJournalEN{SCIENTIA SINICA\enspace Chimica}
\newcommand\ChemSite{chem.scichina.com}
\newcommand\ChemMark{\sffamily\bfseries\ChemSize{8}{10}SCI SIN CHEM}
\newcommand\ChemType{评\quad 述}
\newcommand\ChemTopic{}
\newcommand\ChemCredit{}
\newcommand\ChemCitation{}
\newcommand\ChemDates[3]{\def\ChemDateLine{收稿日期: #1;\enspace 接受日期: #2;\enspace 网络版发表日期: #3}}
\newcommand\ChemIssue[3]{\def\ChemYear{#1}\def\ChemVol{#2}\def\ChemNo{#3}}
\newcommand\ChemRange{1\,\textasciitilde\,\pageref*{LastPage}}
\newcommand\ChemIssueLine{\ChemYear~年\quad 第\ChemVol~卷\quad 第\ChemNo~期}
\newcommand\ChemInfo[4]{\def\ChemTitle{#1}\def\ChemAuthor{#2}\def\ChemAffil{#3}\def\ChemEmail{#4}}
\newcommand\ChemEN[3]{\def\ChemTitleEN{#1}\def\ChemAuthorEN{#2}\def\ChemAffilEN{#3}}
\newcommand\ChemHeader{%
 \noindent\begin{minipage}[c]{129mm}
 \sffamily\heiti\ChemSize{9}{12}\ChemJournal\hfill\ChemIssueLine: \ChemRange\par
 \vskip3bp\hrule height .5bp\vskip2bp
 \ChemJournalEN\hfill\ChemSite
 \end{minipage}\hfill\begin{minipage}[c]{39mm}\raggedleft\ChemMark\end{minipage}\par
 \vskip7bp\noindent{\setlength\fboxsep{1bp}\colorbox[gray]{.68}{\makebox[19mm]{\heiti\ChemSize{11}{13}\ChemType}}}\hspace{7mm}{\heiti\ChemSize{11}{15}\ChemTopic}\par}
\newcommand\ChemFirstFoot{%
 \setlength\fboxsep{4bp}\setlength\fboxrule{.4bp}%
 \fbox{\parbox{\dimexpr\textwidth-2\fboxsep-2\fboxrule\relax}{\ChemSize{7}{9}\heiti 引用格式:\quad\rmfamily\songti\ChemCitation}}\par
 \vskip8bp{\sffamily\ChemSize{7}{9}\ChemCredit\hfill\ChemSite}}
\AddToShipoutPictureFG{%
 \AtPageUpperLeft{\put(\LenToUnit{20mm},\LenToUnit{-26mm}){%
 \ifnum\value{page}>1\relax
 \parbox[b]{\textwidth}{\ChemSize{9}{12}%
 \ifodd\value{page}\hfill\ChemJournal\quad\ChemIssueLine\else\ChemAuthor:\quad\ChemTitle\hfill\fi\par
 \vskip3bp\hrule height .45bp}\fi}}%
 \AtPageLowerLeft{\ifnum\value{page}=1\relax\def\ChemFootY{32mm}\else\def\ChemFootY{26mm}\fi\put(\LenToUnit{20mm},\LenToUnit{\ChemFootY}){%
 \parbox[b]{\textwidth}{\ifnum\value{page}=1\relax\ChemFirstFoot\else
 \ChemSize{9}{11}\ifodd\value{page}\hfill\thepage\else\thepage\hfill\fi\fi}}}}
\newcommand\ChemFront[2]{%
 \hypersetup{pdftitle={\ChemTitle},pdfauthor={\ChemAuthor}}
 \enlargethispage{-13mm}\vspace*{-14mm}\ChemHeader
 \vskip32bp{\noindent\ChemTitleFont\ChemSize{22}{30}\ChemTitle\par}
 \vskip17bp{\noindent\ChemSize{14}{20}\ChemAuthor\textsuperscript{*}\par}
 \vskip4bp{\parindent=0pt\ChemSize{8}{12}\ChemAffil\par *通讯作者, E-mail: \ChemEmail\par\ChemDateLine\par}
 \vskip10bp\hrule height .4bp\vskip7bp
 {\parindent=0pt\ChemAbstractFont\ChemSize{10}{16}{\heiti 摘要}\quad #1\par
 \vskip6bp{\heiti 关键词}\quad #2\par}\vskip7bp\hrule height .4bp\vskip14bp}
\newenvironment{ChemColumns}{\begin{multicols}{2}\raggedcolumns\ChemSize{10}{13.5}\setlength\parindent{2em}}{\end{multicols}}
\newcommand\ChemFigure[4][\linewidth]{%
 \par\addvspace{7bp}\noindent\begin{minipage}{\linewidth}\centering
 \includegraphics[width=#1]{#2}\par\vskip4bp
 \refstepcounter{figure}\raggedright\ChemSize{9}{12}{\heiti 图~\thefigure}\quad #3\par
 \textbf{Figure~\thefigure}\quad #4\par\end{minipage}\par\addvspace{6bp}}
\newenvironment{ChemTable}[2]{%
 \par\addvspace{6bp}\noindent\begin{minipage}{\linewidth}\refstepcounter{table}
 \ChemSize{9}{12}\raggedright{\heiti 表~\thetable}\quad #1\par
 \textbf{Table~\thetable}\quad #2\par\vskip3bp
 \setlength{\tabcolsep}{4bp}\renewcommand{\arraystretch}{1.13}}{\par\end{minipage}\par\addvspace{5bp}}
\newcommand\ChemThanks[1]{\par\addvspace{9bp}\noindent\begin{minipage}{\linewidth}\ChemSize{10}{15}\hangindent=4em{\heiti 致谢}\quad\quad{\ChemAbstractFont #1}\par\end{minipage}\par}
% Bibliography for journal articles. Cite in order of first appearance.
\newcommand\ChemBibFile{references}
\renewcommand{\@biblabel}[1]{#1}
\renewenvironment{thebibliography}[1]{%
 \par\addvspace{12bp}\noindent{\heiti\ChemSize{11}{14}参考文献}\enspace\hrulefill\par\nobreak
 \ChemSize{8}{9.4}\setlength{\parindent}{0pt}%
 \list{\@biblabel{\@arabic\c@enumiv}}{\settowidth{\labelwidth}{#1}\setlength{\labelsep}{.9em}%
 \leftmargin\labelwidth\advance\leftmargin\labelsep\usecounter{enumiv}%
 \setlength{\itemsep}{.2bp}\setlength{\parsep}{0pt}\setlength{\topsep}{6bp}}%
 \sloppy\clubpenalty4000\widowpenalty4000\sfcode\@m=1000\relax}{\endlist}
\newcommand\ChemReferences{\bibliographystyle{chinasci-chem}\bibliography{\ChemBibFile}}
\newcommand\ChemCite[1]{\textsuperscript{\cite{#1}}}
\newcommand\ChemEnglish[2]{\par\addvspace{13bp}\noindent
 \begin{minipage}{\linewidth}\parindent=0pt\raggedright
 {\bfseries\ChemSize{16}{18}\ChemTitleEN\par}\vskip6bp
 {\ChemSize{12}{15}\ChemAuthorEN\textsuperscript{*}\par}\vskip4bp
 {\ChemSize{9}{12}\ChemAffilEN\par *Corresponding author (email: \ChemEmail)\par}\vskip10bp
 \end{minipage}\par\nobreak\vskip7bp
 {\parindent=0pt\ChemSize{9.8}{11.4}\textbf{Abstract:} #1\par\vskip4bp
 \textbf{Keywords:} #2\par}}
\newcommand\ChemTOC[1]{\par\addvspace{7bp}\noindent\begin{minipage}{\linewidth}\centering
 \includegraphics[width=74mm,height=50mm,keepaspectratio]{#1}\par\vskip4bp
 {\ChemSize{9}{12}\heiti 目录图像\enspace\bfseries (Table of Contents graphic)}\end{minipage}\par}
\endinput
