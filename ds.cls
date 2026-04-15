\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ds}[2025/09/14 Classes définissant les documents de cours]


%%% Sections %%%

%\def\ps@headings{%
%	\let\@oddfoot\@empty
%    \def\@oddhead{{\slshape\rightmark}\hfil\thepage}%
%    \let\@mkboth\markboth
%    }
%
%\def\ps@myheadings{%
%    \let\@oddfoot\@empty\let\@evenfoot\@empty
%    \def\@evenhead{\thepage\hfil\slshape\leftmark}%
%    \def\@oddhead{{\slshape\rightmark}\hfil\thepage}%
%    \let\@mkboth\@gobbletwo
%    \let\sectionmark\@gobble
%    }

\pagenumbering{arabic}
\def\thepage{\arabic{page}}


\setcounter{secnumdepth}{3}
\newcounter{part}
\newcounter{section}
\newcounter{subsection}[section]
\newcounter{subsubsection}[subsection]
\newcounter{paragraph}[subsubsection]
\newcounter{subparagraph}[paragraph]

\renewcommand\thesection{\arabic{section}}
\renewcommand\thesubsection{\thesection.\@arabic\c@subsection}
\renewcommand\thesubsubsection{\thesubsection.\@arabic\c@subsubsection}
\renewcommand\theparagraph{\thesubsubsection.\@arabic\c@paragraph}
\renewcommand\thesubparagraph{\theparagraph.\@arabic\c@subparagraph}
\newcommand\section{\@startsection {section}{1}{\z@}%
                                   {-3.5ex \@plus -1ex \@minus -.2ex}%
                                   {2.3ex \@plus.2ex}%
                                   {\normalfont\Large\bfseries}}
\newcommand\subsection{\@startsection{subsection}{2}{\z@}%
                                     {-3.25ex\@plus -1ex \@minus -.2ex}%
                                     {1.5ex \@plus .2ex}%
                                     {\normalfont\large\bfseries}}
\newcommand\subsubsection{\@startsection{subsubsection}{3}{\z@}%
                                     {-3.25ex\@plus -1ex \@minus -.2ex}%
                                     {1.5ex \@plus .2ex}%
                                     {\normalfont\normalsize\bfseries}}
\newcommand\paragraph{\@startsection{paragraph}{4}{\z@}%
                                    {3.25ex \@plus1ex \@minus.2ex}%
                                    {-1em}%
                                    {\normalfont\normalsize\bfseries}}
\newcommand\subparagraph{\@startsection{subparagraph}{5}{\parindent}%
                                       {3.25ex \@plus1ex \@minus .2ex}%
                                       {-1em}%
                                      {\normalfont\normalsize\bfseries}}
%%%



%%% Document variables definitions %%%

\newcommand{\shortauthor}[1]{\gdef\@shortauthor{#1}}%
\newcommand{\promotion}[1]{\gdef\@promotion{#1}}%
\newcommand{\activitytype}[1]{\gdef\@activitytype{#1}}%
\newcommand{\activity}[1]{\gdef\@activity{#1}}%
\newcommand{\module}[1]{\gdef\@module{#1}}%
\newcommand{\uptitle}[1]{\gdef\@uptitle{#1}}%
\newcommand{\type}[1]{\gdef\@type{#1}}%
\newcommand{\preface}[1]{\gdef\@preface{#1}}%


%%% Class Options %%%
 
%Font sizes
\newcommand\@ptsize{}
\DeclareOption{10pt}{\renewcommand\@ptsize{0}}
\DeclareOption{11pt}{\renewcommand\@ptsize{1}}
\DeclareOption{12pt}{\renewcommand\@ptsize{2}}
\DeclareOption{14pt}{\renewcommand\@ptsize{4}}

\DeclareOption{adapt}{
	\renewcommand\@ptsize{4}
	\AtBeginDocument{\onehalfspacing}%
	}
\ExecuteOptions{12pt}
\ProcessOptions
\input{size1\@ptsize.clo}



%Define if answers should be displayed
\newif\if@prof
\@proffalse
\DeclareOption{prof}{\@proftrue}
\newif\if@DR
\@DRfalse
\DeclareOption{DR}{\@DRtrue}
\ProcessOptions\relax
\if@prof
	\type{Prof}
\else
	\type{Élève}
\fi



%%% Title page %%%
\newenvironment{titlepage}
    {%
      \newpage
      \thispagestyle{empty}%
      \setcounter{page}{1}
    }%



%%% Table of contents %%%
\newcommand\@pnumwidth{1.55em}
\newcommand\@tocrmarg{2.55em}
\newcommand\@dotsep{4.5}
\setcounter{tocdepth}{3}
\newcommand\tableofcontents{%
    \section*{\contentsname
        \@mkboth{%
           \MakeUppercase\contentsname}{\MakeUppercase\contentsname}}%
    \@starttoc{toc}%
    }
    
\newcommand*\l@section{\@dottedtocline{2}{1.5em}{1.0em}}
\newcommand*\l@subsection{\@dottedtocline{2}{1.5em}{2.3em}}
\newcommand*\l@subsubsection{\@dottedtocline{3}{3.8em}{3.2em}}
\newcommand*\l@paragraph{\@dottedtocline{4}{7.0em}{4.1em}}
\newcommand*\l@subparagraph{\@dottedtocline{5}{10em}{5em}}


%%% Package import %%%
\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage[french]{babel}
\RequirePackage{graphicx}
\RequirePackage{xfrac}
\RequirePackage{float}
\RequirePackage{amsmath,amsfonts,amssymb}
\RequirePackage{ulem}
\RequirePackage{tikz}
\RequirePackage{multicol}
\RequirePackage{tabularx} 
\RequirePackage{multirow}
\RequirePackage{xcolor}
\RequirePackage{color}
\RequirePackage{colortbl}
\RequirePackage{array,multirow,makecell}
\RequirePackage{framed}
\RequirePackage{fancyhdr}
\RequirePackage{setspace}
\RequirePackage{hyperref}
\RequirePackage{bookmark}
\RequirePackage[a4paper,left=2cm,right=2cm,top=2cm,bottom=2cm]{geometry}
\RequirePackage[sfdefault]{roboto}  %% Option 'sfdefault' only if the base font of the document is to be sans serif
\RequirePackage{titlesec}
\titlespacing{\section}{0pt}{\baselineskip}{\baselineskip}


\setlength\arraycolsep{5pt}
\setlength\tabcolsep{6pt}
\setlength\arrayrulewidth{.4pt}
\setlength\doublerulesep{2pt}



\newcolumntype{R}[1]{>{\centering\arraybackslash }b{#1}}
\newcolumntype{L}[1]{>{\centering\arraybackslash }b{#1}}
\newcolumntype{C}[1]{>{\centering\arraybackslash }b{#1}}

\newcommand*\diff{\mathrm{d}}

\setlength{\parindent}{1cm}
\setlength{\parskip}{1ex plus 0.5ex minus 0.2ex}
\newcommand{\hsp}{\hspace{20pt}}
\newcommand{\HRule}{\rule{\linewidth}{0.5mm}}


\pagestyle{fancy}
\fancyhf{}
\renewcommand{\footrulewidth}{.5pt}
%\setlength\voffset{-15pt}

%%% Packages Variable definitions %%%
\cfoot{\thepage}
\rhead{\@activitytype}
\lhead{\@module}
\rfoot{\@activity}
\lfoot{\@promotion}

%%% Question & Answer Definition %%%
\newcounter{quest}
\setcounter{quest}{1}
\definecolor{colboxcolor}{HTML}{F8E0E0}
\newcommand{\question}[2]{%
~\par\noindent\textbf{\textsc{{Question \thequest \stepcounter{quest}:}\hspace{1em}}}#1%
\if@prof
\if#2\@empty
%
\else
\def\FrameCommand{\fcolorbox{red}{colboxcolor}}%
   \MakeFramed{\advance\hsize-\width \FrameRestore}\flushleft\textbf{\textsc{\underline{Éléments de réponse :}}}\\#2%
   \endMakeFramed%
   \fi
   \fi
   }
   
\newcommand{\bonus}[2]{%
\par\textbf{\textsc{\underline{Question Bonus:}\\~\\\noindent}}#1%
\if@prof
\if#2\@empty
%
\else
\def\FrameCommand{\fcolorbox{red}{colboxcolor}}%
   \MakeFramed{\advance\hsize-\width \FrameRestore}\flushleft\textbf{\textsc{\underline{Éléments de réponse :}}}\\#2%
   \endMakeFramed%
   \fi
   \fi
   }
   
   
%%% Titlepage definitions %%%
\renewcommand{\maketitle}{\begin{titlepage}%
  \if@DR{\Large Nom :}\fi  
  \begin{sffamily}
  \begin{center}
~\\
	\vspace{3cm}
    {\Large\@uptitle}\\[1.5cm]

    \HRule \\[0.4cm]
    { \huge \bfseries \@title} \\[0.4cm] 

    \HRule \\[1cm]

    \begin{minipage}{0.5\textwidth}
      \begin{flushleft} \large
        \textsc{\@author}\\
      \end{flushleft}
    \end{minipage}
    \begin{minipage}{0.4\textwidth}
      \begin{flushright} \large
        \@promotion\\
      \end{flushright}
    \end{minipage}

    \vfill
    \end{center}
\end{sffamily}
\begin{center}
\@preface
\end{center}
\vfill
\newpage
\end{titlepage}}


%% Float and figures %%
\setlength\arraycolsep{5\p@}
\setlength\tabcolsep{6\p@}
\setlength\arrayrulewidth{.4\p@}
\setlength\doublerulesep{2\p@}
\setlength\tabbingsep{\labelsep}
\skip\@mpfootins = \skip\footins
\setlength\fboxsep{3\p@}
\setlength\fboxrule{.4\p@}

\renewcommand \theequation {\@arabic\c@equation}

\newcounter{figure}
\renewcommand \thefigure {\@arabic\c@figure}
\def\fps@figure{tbp}
\def\ftype@figure{1}
\def\ext@figure{lof}
\def\fnum@figure{\figurename\nobreakspace\thefigure}
\newenvironment{figure}
	{\@float{figure}}
	{\end@float}
\newenvironment{figure*}
	{\@dblfloat{figure}}
	{\end@dblfloat}

\newcounter{table}
\renewcommand\thetable{\@arabic\c@table}
\def\fps@table{tbp}
\def\ftype@table{2}
\def\ext@table{lot}
\def\fnum@table{\tablename\nobreakspace\thetable}
\newenvironment{table}
	{\@float{table}}
	{\end@float}
\newenvironment{table*}
	{\@dblfloat{table}}
	{\end@dblfloat}

\newlength\abovecaptionskip
\newlength\belowcaptionskip
\setlength\abovecaptionskip{10\p@}
\setlength\belowcaptionskip{0\p@}
\long\def\@makecaption#1#2{%
	\vskip\abovecaptionskip
	\sbox\@tempboxa{#1: #2}%
	\ifdim \wd\@tempboxa >\hsize
		#1: #2\par
	\else
		\global \@minipagefalse
		\hb@xt@\hsize{\hfil\box\@tempboxa\hfil}%
	\fi
	\vskip\belowcaptionskip}
	



%%% Adapt itemize items %%%
\AtBeginDocument{
\renewcommand*\labelitemi{\scriptsize $\square$ }
\renewcommand*\labelitemii{\rule{2pt}{2pt} }
\renewcommand*\labelitemiii{\bf - }

}

