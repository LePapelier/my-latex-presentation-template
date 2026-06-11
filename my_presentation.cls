\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{my_presentation}

\LoadClass{beamer}

\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage[french]{babel}
\RequirePackage{lmodern}
\RequirePackage{graphicx}
\RequirePackage{xcolor}
\RequirePackage{tikz}
\RequirePackage{calc}
\usetikzlibrary{calc,arrows.meta,positioning,shapes.geometric,patterns,fit}
\usetikzlibrary{overlay-beamer-styles}
\RequirePackage{pgfgantt}
\RequirePackage{tabularx}
\RequirePackage[skins,breakable]{tcolorbox}
\RequirePackage[style=authoryear, maxcitenames=1, maxbibnames=99]{biblatex}
\RequirePackage{etoolbox}
\RequirePackage{xspace}

\addbibresource{references.bib}

\usetheme{Madrid}
\usecolortheme{seahorse}

% --- Flat item styles (no 3D ball effect) ---
\setbeamertemplate{itemize item}[circle]
\setbeamertemplate{itemize subitem}[square]
\setbeamertemplate{itemize subsubitem}[circle]
\setbeamertemplate{enumerate item}[circle]
\setbeamertemplate{enumerate subitem}[circle]
\setbeamertemplate{enumerate subsubitem}[circle]
\setbeamertemplate{enumerate mini template}[circle]
\setbeamertemplate{section in toc}{%
  \leavevmode\leftskip=3em%
  \hbox to 2em{%
    \begin{pgfpicture}{-1.2ex}{0ex}{1.2ex}{1.5ex}
      \color{currentsectioncolor!75!black}
      \pgfpathcircle{\pgfpoint{0pt}{.5ex}}{1ex}
      \pgfusepath{fill}
      \pgftext[base]{\color{white}\footnotesize\inserttocsectionnumber}
    \end{pgfpicture}\hfil
  }%
  \inserttocsection\par
}
\setbeamertemplate{subsection in toc}{%
  \leavevmode\leftskip=5em%
  \hbox to 2em{%
    \begin{pgfpicture}{-1ex}{0ex}{1ex}{1.2ex}
      \color{currentsectioncolor!60!black}
      \pgfpathcircle{\pgfpoint{0pt}{.4ex}}{0.75ex}
      \pgfusepath{fill}
    \end{pgfpicture}\hfil
  }%
  \inserttocsubsection\par
}
\setbeamertemplate{subsection in toc}{
  \leavevmode\leftskip=5em%
  \hbox to 2em{%
    \begin{pgfpicture}{-1ex}{0ex}{1ex}{1.2ex}
      \color{currentsectioncolor!60!black}
      \pgfpathcircle{\pgfpoint{0pt}{.4ex}}{0.75ex}
      \pgfusepath{fill}
    \end{pgfpicture}\hfil
  }%
  \inserttocsubsection\par
}
\setbeamerfont{section in toc}{size=\large}
\setbeamerfont{subsection in toc}{size=\normalsize}

% --- Supervisor command ---
\newcommand{\supervisor}[1]{\def\insertsupervisor{#1}}
\supervisor{}

% --- Simple footline before the first section ---
\setbeamertemplate{footline}{
  \leavevmode%
  \hbox{%
    % Author
    \begin{beamercolorbox}[wd=.25\paperwidth,ht=2.5ex,dp=1ex,center]{author in head/foot}
      \usebeamerfont{author in head/foot}\insertauthor
    \end{beamercolorbox}%
    % Title
    \begin{beamercolorbox}[wd=.60\paperwidth,ht=2.5ex,dp=1ex,center]{title in head/foot}
      \usebeamerfont{title in head/foot}\inserttitle
    \end{beamercolorbox}%
    % Page number
    \begin{beamercolorbox}[wd=.15\paperwidth,ht=2.5ex,dp=1ex,center]{date in head/foot}
      \usebeamerfont{date in head/foot}\insertframenumber{} / \inserttotalframenumber
    \end{beamercolorbox}%
  }%
  \vskip0pt%
}
\setbeamertemplate{navigation symbols}{}

% --- Pastel gradients for sections ---
% colorindex = 0 : pastel blue
\definecolor{pastel00}{RGB}{174,198,207} % author
\definecolor{pastel01}{RGB}{186,212,220} % title
\definecolor{pastel02}{RGB}{198,226,233} % section
\definecolor{pastel03}{RGB}{210,240,245} % page

% colorindex = 1 : pastel pink
\definecolor{pastel10}{RGB}{255,179,186}
\definecolor{pastel11}{RGB}{255,191,196}
\definecolor{pastel12}{RGB}{255,203,206}
\definecolor{pastel13}{RGB}{255,215,216}

% colorindex = 2 : pastel orange
\definecolor{pastel20}{RGB}{255,223,186}
\definecolor{pastel21}{RGB}{255,230,200}
\definecolor{pastel22}{RGB}{255,238,214}
\definecolor{pastel23}{RGB}{255,245,228}

% colorindex = 3 : soft green / yellow
\definecolor{pastel30}{RGB}{200,255,180}
\definecolor{pastel31}{RGB}{210,255,190}
\definecolor{pastel32}{RGB}{220,255,200}
\definecolor{pastel33}{RGB}{230,255,210}

% Default colors (section 0)
\colorlet{currentauthorcolor}{pastel00}
\colorlet{currenttitlecolor}{pastel01}
\colorlet{currentsectioncolor}{pastel02}
\colorlet{currentpagecolor}{pastel03}

% --- Funky titlepage colors ---
\definecolor{funkypink}{RGB}{255,80,130}
\definecolor{funkyblue}{RGB}{70,140,255}
\definecolor{funkypurple}{RGB}{130,90,255}
\definecolor{bgdark}{RGB}{18,18,28}

% tcolorbox style following the current section color
\tcbset{
  basebox/.style={
    enhanced,
    colback=currentsectioncolor!12,
    colframe=currentsectioncolor!75!black,
    fonttitle=\bfseries,
    boxrule=0.8pt,
    arc=1mm,
    drop fuzzy shadow,
    before skip=2pt,
    after skip=2pt
  },
  sectionbox/.style={
    basebox,
    coltitle=black
  },
  theorembox/.style={
    basebox,
    colback=currentsectioncolor!12,
    colframe=currentsectioncolor!75!black,
    coltitle=white,
    colbacktitle=currentsectioncolor!75!black
  },
  lemmabox/.style={
    basebox,
    colback=currentsectioncolor!14,
    colframe=currentsectioncolor!70!black,
    coltitle=white,
    colbacktitle=currentsectioncolor!70!black
  },
  definitionbox/.style={
    basebox,
    colback=currentsectioncolor!10,
    colframe=currentsectioncolor!80!black,
    coltitle=white,
    colbacktitle=currentsectioncolor!80!black
  },
  examplebox/.style={
    basebox,
    colback=currentsectioncolor!16,
    colframe=currentsectioncolor!60!black,
    coltitle=white,
    colbacktitle=currentsectioncolor!60!black,
  },
  corollarybox/.style={
    basebox,
    colback=currentsectioncolor!13,
    colframe=currentsectioncolor!72!black,
    coltitle=white,
    colbacktitle=currentsectioncolor!72!black
  },
  proofbox/.style={
    basebox,
    colback=currentsectioncolor!8,
    colframe=currentsectioncolor!50!black,
    coltitle=black,
    colbacktitle=currentsectioncolor!30
  }
}

% Load amsthm after tcolorbox styles are defined
\RequirePackage{amsthm}



% --- Footline with 4 boxes ---
\newcommand{\setcustomfootline}{
\setbeamertemplate{footline}{
  \leavevmode%
  \hbox{%
    % Author
    \begin{beamercolorbox}[wd=.25\paperwidth,ht=2.5ex,dp=1ex,center]{author in head/foot}
      \usebeamerfont{author in head/foot}\insertauthor
    \end{beamercolorbox}%
    % Section
    \begin{beamercolorbox}[wd=.60\paperwidth,ht=2.5ex,dp=1ex,center]{section in head/foot}
      \usebeamerfont{section in head/foot}\insertsection
    \end{beamercolorbox}%
    % Page number
    \begin{beamercolorbox}[wd=.15\paperwidth,ht=2.5ex,dp=1ex,center]{date in head/foot}
      \usebeamerfont{date in head/foot}\insertframenumber{} / \inserttotalframenumber
    \end{beamercolorbox}%
  }%
  \vskip0pt%
}
}

% --- Automatic pastel colors by section ---
\newcount\colorindex
\colorindex=0
\makeatletter
\newcommand{\setsectioncolors}{%
  \ifnum\colorindex=0
    \colorlet{currentauthorcolor}{pastel00}
    \colorlet{currenttitlecolor}{pastel01}
    \colorlet{currentsectioncolor}{pastel02}
    \colorlet{currentpagecolor}{pastel03}
    \colorlet{currentitemcolor}{pastel00!80!black}
  \else\ifnum\colorindex=1
    \colorlet{currentauthorcolor}{pastel10}
    \colorlet{currenttitlecolor}{pastel11}
    \colorlet{currentsectioncolor}{pastel12}
    \colorlet{currentpagecolor}{pastel13}
    \colorlet{currentitemcolor}{pastel10!80!black}
  \else\ifnum\colorindex=2
    \colorlet{currentauthorcolor}{pastel20}
    \colorlet{currenttitlecolor}{pastel21}
    \colorlet{currentsectioncolor}{pastel22}
    \colorlet{currentpagecolor}{pastel23}
    \colorlet{currentitemcolor}{pastel20!80!black}
  \else
    \colorlet{currentauthorcolor}{pastel30}
    \colorlet{currenttitlecolor}{pastel31}
    \colorlet{currentsectioncolor}{pastel32}
    \colorlet{currentpagecolor}{pastel33}
    \colorlet{currentitemcolor}{pastel30!80!black}
  \fi\fi\fi
}

% --- Add a Plan slide at the beginning of each section ---
\AtBeginSection[]{
  % Redefine standard footline
  \setcustomfootline
  % Advance color index
  \advance\colorindex by 1
  \ifnum\colorindex>3 \colorindex=0 \fi
  \setsectioncolors

  % Apply colors for normal frames
  \setbeamercolor{author in head/foot}{bg=currentauthorcolor,fg=black}
  \setbeamercolor{title in head/foot}{bg=currenttitlecolor,fg=black}
  \setbeamercolor{section in head/foot}{bg=currentsectioncolor,fg=black}
  \setbeamercolor{date in head/foot}{bg=currentpagecolor,fg=black}
  \setbeamercolor{frametitle}{bg=currentsectioncolor,fg=black}
  \setbeamercolor{item}{fg=currentitemcolor}
  \setbeamercolor{section in toc}{fg=currentsectioncolor!60!black}
  \setbeamercolor{subsection in toc}{fg=currentsectioncolor!40!black}

  % Intermediate Plan slide: use default Seahorse
  {
    \setbeamertemplate{footline}{}
    \setbeamercolor{frametitle}{use=structure,fg=structure.fg,bg=structure.bg}

    \begin{frame}[noframenumbering]
      \tableofcontents[sectionstyle=show/shaded,subsectionstyle=hide]
    \end{frame}
  }
}

\AtBeginSubsection[]{
  % Redéfinir le footline si nécessaire
  \setcustomfootline
  % Couleurs ou autres personnalisations
  \advance\colorindex by 1
  \ifnum\colorindex>3 \colorindex=0 \fi
  \setsectioncolors

  % Appliquer les couleurs pour les frames normales
  \setbeamercolor{author in head/foot}{bg=currentauthorcolor,fg=black}
  \setbeamercolor{title in head/foot}{bg=currenttitlecolor,fg=black}
  \setbeamercolor{section in head/foot}{bg=currentsectioncolor,fg=black}
  \setbeamercolor{date in head/foot}{bg=currentpagecolor,fg=black}
  \setbeamercolor{frametitle}{bg=currentsectioncolor,fg=black}
  \setbeamercolor{item}{fg=currentitemcolor}
  \setbeamercolor{section in toc}{fg=currentsectioncolor!60!black}
  \setbeamercolor{subsection in toc}{fg=currentsectioncolor!40!black}

  % Slide Plan pour sous-section
  {
    \setbeamertemplate{footline}{}
    \setbeamercolor{frametitle}{use=structure,fg=structure.fg,bg=structure.bg}

    \begin{frame}[noframenumbering]
      \tableofcontents[sectionstyle=show/shaded,subsectionstyle=show/shaded]
    \end{frame}
  }
}

% ==================================================
% Original modern title page — pastel rainbow
% ==================================================

\definecolor{pastelPink}{RGB}{255,182,193}
\definecolor{pastelBlue}{RGB}{174,198,255}
\definecolor{pastelLilac}{RGB}{200,182,255}
\definecolor{pastelMint}{RGB}{182,255,210}
\definecolor{pastelPeach}{RGB}{255,218,185}
\definecolor{pastelYellow}{RGB}{255,248,185}
\definecolor{pastelCoral}{RGB}{255,160,170}
\definecolor{pastelSky}{RGB}{160,200,255}
\definecolor{pastelViolet}{RGB}{190,170,250}

\newlength{\stripeH}
\setlength{\stripeH}{\paperheight}
\newlength{\stripeW}
\setlength{\stripeW}{2cm}

\setbeamertemplate{title page}{
\begin{tikzpicture}[remember picture,overlay,shift={(current page.south west)}]

\fill[white] (0,0) rectangle (\paperwidth,\paperheight);

\fill[pastelPink]   (-\paperheight,0) -- (-\paperheight+\stripeW,0) -- (\stripeW,\paperheight) -- (0,\paperheight) -- cycle;
\fill[pastelCoral]  (-\paperheight+\stripeW,0) -- (-\paperheight+2\stripeW,0) -- (2\stripeW,\paperheight) -- (\stripeW,\paperheight) -- cycle;
\fill[pastelPeach]  (-\paperheight+2\stripeW,0) -- (-\paperheight+3\stripeW,0) -- (3\stripeW,\paperheight) -- (2\stripeW,\paperheight) -- cycle;
\fill[pastelYellow] (-\paperheight+3\stripeW,0) -- (-\paperheight+4\stripeW,0) -- (4\stripeW,\paperheight) -- (3\stripeW,\paperheight) -- cycle;
\fill[pastelMint]   (-\paperheight+4\stripeW,0) -- (-\paperheight+5\stripeW,0) -- (5\stripeW,\paperheight) -- (4\stripeW,\paperheight) -- cycle;
\fill[pastelSky]    (-\paperheight+5\stripeW,0) -- (-\paperheight+6\stripeW,0) -- (6\stripeW,\paperheight) -- (5\stripeW,\paperheight) -- cycle;
\fill[pastelBlue]   (-\paperheight+6\stripeW,0) -- (-\paperheight+7\stripeW,0) -- (7\stripeW,\paperheight) -- (6\stripeW,\paperheight) -- cycle;
\fill[pastelLilac]  (-\paperheight+7\stripeW,0) -- (-\paperheight+8\stripeW,0) -- (8\stripeW,\paperheight) -- (7\stripeW,\paperheight) -- cycle;
\fill[pastelViolet] (-\paperheight+8\stripeW,0) -- (-\paperheight+9\stripeW,0) -- (9\stripeW,\paperheight) -- (8\stripeW,\paperheight) -- cycle;

\fill[pastelViolet,opacity=0.60] (-\paperheight+1cm,0) -- (-\paperheight+1cm+\stripeW,0) -- (1cm+\stripeW,\paperheight) -- (1cm,\paperheight) -- cycle;
\fill[pastelPink,opacity=0.60]   (-\paperheight+1cm+\stripeW,0) -- (-\paperheight+1cm+2\stripeW,0) -- (1cm+2\stripeW,\paperheight) -- (1cm+\stripeW,\paperheight) -- cycle;
\fill[pastelCoral,opacity=0.60]  (-\paperheight+1cm+2\stripeW,0) -- (-\paperheight+1cm+3\stripeW,0) -- (1cm+3\stripeW,\paperheight) -- (1cm+2\stripeW,\paperheight) -- cycle;
\fill[pastelPeach,opacity=0.60]  (-\paperheight+1cm+3\stripeW,0) -- (-\paperheight+1cm+4\stripeW,0) -- (1cm+4\stripeW,\paperheight) -- (1cm+3\stripeW,\paperheight) -- cycle;
\fill[pastelYellow,opacity=0.60] (-\paperheight+1cm+4\stripeW,0) -- (-\paperheight+1cm+5\stripeW,0) -- (1cm+5\stripeW,\paperheight) -- (1cm+4\stripeW,\paperheight) -- cycle;
\fill[pastelMint,opacity=0.60]   (-\paperheight+1cm+5\stripeW,0) -- (-\paperheight+1cm+6\stripeW,0) -- (1cm+6\stripeW,\paperheight) -- (1cm+5\stripeW,\paperheight) -- cycle;
\fill[pastelSky,opacity=0.60]    (-\paperheight+1cm+6\stripeW,0) -- (-\paperheight+1cm+7\stripeW,0) -- (1cm+7\stripeW,\paperheight) -- (1cm+6\stripeW,\paperheight) -- cycle;
\fill[pastelBlue,opacity=0.60]   (-\paperheight+1cm+7\stripeW,0) -- (-\paperheight+1cm+8\stripeW,0) -- (1cm+8\stripeW,\paperheight) -- (1cm+7\stripeW,\paperheight) -- cycle;
\fill[pastelLilac,opacity=0.60]  (-\paperheight+1cm+8\stripeW,0) -- (-\paperheight+1cm+9\stripeW,0) -- (1cm+9\stripeW,\paperheight) -- (1cm+8\stripeW,\paperheight) -- cycle;
\fill[pastelViolet,opacity=0.60] (-\paperheight+1cm+9\stripeW,0) -- (-\paperheight+1cm+10\stripeW,0) -- (1cm+10\stripeW,\paperheight) -- (1cm+9\stripeW,\paperheight) -- cycle;

\fill[white, rounded corners=14pt] (0.6,0.6) rectangle (12.1,8.8);
\draw[black!20, rounded corners=14pt, thick] (0.6,0.6) rectangle (12.1,8.8);

\end{tikzpicture}

\vspace{0.9cm}

\begin{flushleft}
\hspace*{1.2cm}
\begin{minipage}{9cm}

{\fontsize{28}{32}\selectfont\fontfamily{pag}\selectfont\bfseries\raggedleft
\color{black!88}\inserttitle\par}

\ifx\insertsubtitle\@empty\else
\vspace{0.35cm}
{\Large\raggedright\color{pastelCoral!90!black}\insertsubtitle\par}
\fi

\vspace{0.6cm}

{\large\raggedright\color{black!70}\insertauthor\par}

\ifx\insertsupervisor\@empty\else
\vspace{0.1cm}
{\normalsize\raggedright\color{black!50}\includegraphics[height=0.75em]{assets/images/logos/glasses-icon.pdf}\;\insertsupervisor}
\fi

\ifx\insertinstitute\@empty\else
\vspace{0.1cm}
{\normalsize\raggedright\color{black!50}\includegraphics[height=0.75em]{assets/images/logos/institute-icon.pdf}\;\insertinstitute}
\fi \hfill {\small\raggedright\color{black!45}\insertdate\par}

\end{minipage}
\end{flushleft}
}
\makeatother

\def\maketitle{\frame[plain,noframenumbering]{\titlepage}}

% Use plain frame for title page to avoid any header/footer
\def\maketitle{\frame[plain,noframenumbering]{\titlepage}}

\renewtcolorbox[auto counter, number within=section]{example}[1][]{
  examplebox,
  breakable,
  title={Example\ifstrempty{#1}{}{ (#1)}}
}
\renewtcolorbox[auto counter, number within=section]{definition}[1][]{
  definitionbox,
  breakable,
  title={Definition\ifstrempty{#1}{}{ (#1)}}
}

% Command to create new boxed theorem environments that inherit from basebox
\newcommand{\newmyboxedtheorem}[2][]{%
  % #1 = optional style (default: basebox)
  % #2 = environment name
  \ifstrempty{#1}{%
    \def\@thmstyle{basebox}%
  }{%
    \def\@thmstyle{#1}%
  }%
  \ifcsdef{end#2}{%
    \renewtcolorbox[auto counter, number within=section]{#2}[1][]{%
      \@thmstyle,
      title={#2\ifstrempty{##1}{}{ (##1)}}
    }%
  }{%
    \newtcolorbox[auto counter, number within=section]{#2}[1][]{%
      \@thmstyle,
      title={#2\ifstrempty{##1}{}{ (##1)}}
    }%
  }%
}

% Theorem environments will be handled by beamer templates with theorembox style

% Customize beamer theorem templates to use tcolorbox with differentiated styles
\setbeamertemplate{theorem begin}
{%
  \ifstrequal{\inserttheoremname}{Lemma}{%
    \begin{tcolorbox}[lemmabox,title=\inserttheoremname\if\relax\inserttheoremaddition\relax\else\ (\inserttheoremaddition)\fi]%
  }{%
  \ifstrequal{\inserttheoremname}{Corollary}{%
    \begin{tcolorbox}[corollarybox,title=\inserttheoremname\if\relax\inserttheoremaddition\relax\else\ (\inserttheoremaddition)\fi]%
  }{%
  \ifstrequal{\inserttheoremname}{Proof}{%
    \begin{tcolorbox}[proofbox,title=\inserttheoremname\if\relax\inserttheoremaddition\relax\else\ (\inserttheoremaddition)\fi]%
  }{%
    \begin{tcolorbox}[theorembox,title=\inserttheoremname\if\relax\inserttheoremaddition\relax\else\ (\inserttheoremaddition)\fi]%
  }}}%
}
\setbeamertemplate{theorem end}
{%
  \end{tcolorbox}%
}

% Define additional theorem environments that beamer doesn't define by default
\newtheorem{proposition}{Proposition}
\newtheorem{remark}{Remark}

