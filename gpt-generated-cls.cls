% gpt-generated-cls.cls
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{gpt-generated-cls.cls}[2025/10/30 Seminar Lecture Class]

% Load base class
\LoadClass[a4paper,12pt]{article}

% Packages for formatting and graphics
\RequirePackage{graphicx}
\RequirePackage{xcolor}
\RequirePackage{geometry}
\RequirePackage{titling}
\RequirePackage{fancyhdr}
\RequirePackage{setspace}
\RequirePackage{lmodern}
\RequirePackage{svg}

% Page setup
\geometry{margin=2.5cm}

% Define metadata commands
\newcommand{\LectureTitle}{}
\newcommand{\AuthorName}{}
\newcommand{\CampTitle}{}
\newcommand{\LectureDate}{}
\newcommand{\OrgLogo}{logos/trojsten.svg}
\newcommand{\SeminarLogo}{logos/kms.svg}

\newcommand{\setLectureTitle}[1]{\renewcommand{\LectureTitle}{#1}}
\newcommand{\setAuthorName}[1]{\renewcommand{\AuthorName}{#1}}
\newcommand{\setCampTitle}[1]{\renewcommand{\CampTitle}{#1}}
\newcommand{\setLectureDate}[1]{\renewcommand{\LectureDate}{#1}}

% Title page definition
\renewcommand{\maketitle}{
    \thispagestyle{empty}
    \begin{center}
        \vspace*{1cm}
        \begin{minipage}{0.45\textwidth}
            \raggedright
            \ifx\OrgLogo\empty\else
                \includesvg[height=2cm]{\OrgLogo}
            \fi
        \end{minipage}
        \hfill
        \begin{minipage}{0.45\textwidth}
            \raggedleft
            \ifx\SeminarLogo\empty\else
                \includesvg[height=2cm]{\SeminarLogo}
            \fi
        \end{minipage}

        \vspace{2cm}
        {\LARGE\bfseries \LectureTitle \par}
        \vspace{1.5cm}

        {\large \AuthorName \par}
        \vspace{0.5cm}

        {\normalsize \CampTitle \par}
        \vspace{0.3cm}

        {\normalsize \LectureDate \par}
        \vfill
    \end{center}
    % \clearpage
}
