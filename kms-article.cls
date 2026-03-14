% kms-article.cls
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{kms-article}[2025/10/30 Custom class by Denys Andrukhovskyi for KMS]

% Language option
\newif\if@czech
\@czechfalse
\DeclareOption{czech}{\@czechtrue}
\DeclareOption{slovak}{\@czechfalse}
\ProcessOptions\relax

% Base class
\LoadClass[12pt]{article}

% Page geometry
\RequirePackage{geometry}

% TODO: change
\geometry{
  a4paper,
  top=25mm,
  bottom=18mm,
  right=21mm,
  left=22mm
}

% Header & footer 
% TODO: change
\RequirePackage{fancyhdr}
\RequirePackage{lastpage}
% \setlength{\headheight}{16pt}
\pagestyle{fancy}

\fancyhead[L]{\LectureTitle}
% \fancyhead[R]{\today}
\fancyfoot[C]{\thepage/\pageref*{LastPage}} % TODO fix last page issue

% Optional tweaks (can be uncommented)
% \renewcommand{\headrulewidth}{0.2pt} 
% \setlength{\headheight}{16pt} 

% Lists
\RequirePackage{enumerate}
\RequirePackage[shortlabels]{enumitem}

% Math
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{amsfonts}
\RequirePackage{amsthm}
\RequirePackage{mathrsfs}

% Other useful packages
\RequirePackage{centernot}
\RequirePackage{framed}
\RequirePackage{graphicx}
\graphicspath{{logos/}}

% Language - load appropriate language
\if@czech
    \RequirePackage[czech]{babel}
    % Czech translations as commands
    \newcommand{\theoremname}{Věta}
    \newcommand{\claimname}{Tvrzení}
    \newcommand{\lemmaname}{Lemma}
    \newcommand{\corollaryname}{Důsledek}
    \newcommand{\definitionname}{Definice}
    \newcommand{\examplename}{Příklad}
    \newcommand{\exercisename}{Cvičení}
    \newcommand{\taskname}{Úloha}
    \newcommand{\solname}{Řešení.}
    \renewcommand*{\proofname}{Důkaz}
\else
    \RequirePackage[utf8]{inputenc}   % tell pdfLaTeX the file is UTF-8
    \RequirePackage[T1]{fontenc}      % proper accented glyphs
    \RequirePackage[slovak]{babel}
    % Slovak translations as commands
    \newcommand{\theoremname}{Veta}
    \newcommand{\claimname}{Tvrdenie}
    \newcommand{\lemmaname}{Lema}
    \newcommand{\corollaryname}{Dôsledok}
    \newcommand{\definitionname}{Definícia}
    \newcommand{\examplename}{Príklad}
    \newcommand{\exercisename}{Cvičenie}
    \newcommand{\taskname}{Úloha}
    \newcommand{\solname}{Riešenie.}
    \renewcommand*{\proofname}{Dôkaz}
\fi

\newcommand{\hintsname}{Hinty}

% Theorem environments
\newtheorem{theorem}{\theoremname}
\newtheorem{claim}[theorem]{\claimname}
\newtheorem{lemma}[theorem]{\lemmaname}
\newtheorem{corollary}{\corollaryname}[theorem]

\theoremstyle{definition}
\newtheorem{definition}{\definitionname}

\newtheorem{example}{\examplename}
\theoremstyle{definition}
\newtheorem{exercise}{\exercisename}
\newtheorem{task}{\taskname}

\newenvironment{solution}
  {\par\addvspace{\topsep}\normalfont
   \noindent \textit{\solname}\ \ignorespaces}
  {\par\addvspace{\topsep}}

% Sets:
\newcommand{\N}{\mathbb{N}}
\newcommand{\Z}{\mathbb{Z}}
\newcommand{\Q}{\mathbb{Q}}
\newcommand{\R}{\mathbb{R}}
% \newcommand{\C}{\mathbb{C}}


%%%%%%%%%%%%%%%%
%%%% TITLE %%%%%
%%%%%%%%%%%%%%%%
% Packages for formatting and graphics

\RequirePackage{xcolor}
\RequirePackage{titling}
\RequirePackage{setspace}
\RequirePackage{lmodern}

% Define metadata commands
\newcommand{\LectureTitle}{}
\newcommand{\AuthorName}{}
\newcommand{\CampTitle}{}
\newcommand{\LectureDate}{}
\newcommand{\OrgLogo}{logos/trojsten.pdf}
\newcommand{\SeminarLogo}{logos/kms.pdf}

\newcommand{\setLectureTitle}[1]{\renewcommand{\LectureTitle}{#1}}
\newcommand{\setAuthorName}[1]{\renewcommand{\AuthorName}{#1}}
\newcommand{\setCampTitle}[1]{\renewcommand{\CampTitle}{#1}}
\newcommand{\setLectureDate}[1]{\renewcommand{\LectureDate}{#1}}

% Title page definition

% Define a special style for the first page so we fix header and footer
\fancypagestyle{firstpage}{
    \fancyhf{} % Clear all header/footer fields
    \fancyfoot[C]{\thepage/\pageref*{LastPage}} % Keep footer TODO: fix last page issue
    \renewcommand{\headrulewidth}{0pt} % No header line
}

\renewcommand{\maketitle}{
    \thispagestyle{firstpage}
    \begin{center}
        \begin{minipage}{0.45\textwidth}
            \raggedright
            \ifx\OrgLogo\empty\else
                \includegraphics[height=2cm]{\OrgLogo}
            \fi
        \end{minipage}
        \hfill
        \begin{minipage}{0.45\textwidth}
            \raggedleft
            \ifx\SeminarLogo\empty\else
                \includegraphics[height=2cm]{\SeminarLogo}
            \fi
        \end{minipage}

        \vspace{0.5cm}
        {\LARGE\bfseries \LectureTitle \par}
         \vspace{0.25cm}

        {\large \AuthorName \par}
%         \vspace{0.5cm}

%         {\normalsize \CampTitle \par}
        % \vspace{0.3cm}

        % {\normalsize \LectureDate \par}
        % \vfill
    \end{center}
    % \clearpage
}

%%%%%%%%%%%%%%%%%%%%
%%%% END TITLE %%%%%
%%%%%%%%%%%%%%%%%%%%


%%%%%%%%%%%%%%%%%%%%
%%%% HINTS START %%%
%%%%%%%%%%%%%%%%%%%%

\RequirePackage{ifthen}
% \RequirePackage{answers}
\RequirePackage{hyperref}

% Setup counters
\newcounter{hindex}\setcounter{hindex}{0}
\newcounter{hintcounter}\setcounter{hintcounter}{0}

% Define \addhint and \gethint
\newcommand\addhint[1]{%
	\stepcounter{hintcounter}%
	\ref{hint:\thehintcounter}%
	\expandafter\gdef\csname hintlist\thehintcounter\endcsname{#1}%
}
\newcommand\gethint[1]{%
	\item \csname hintlist#1\endcsname \label{hint:#1}
}
\newenvironment{hints}{\footnotesize \normalfont \textbf{\hintsname}:}{\hspace{-0.5ex}}

\newcommand{\printhints}{
    \section*{Hinty}
    \begin{enumerate}
\small
\itemsep2pt
\setcounter{hindex}{0}%
\whiledo{\value{hindex} < \value{hintcounter}}{%
 \addtocounter{hindex}{1}%
 \gethint{\thehindex}
}
\end{enumerate}
}
