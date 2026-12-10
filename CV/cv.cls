% ---------------------------------------------------------------------------
% cv.cls — class for the full CV (main.tex) and the publication list.
%
% Based on the CV class by Hannah W. Richards (CC BY 4.0, 2019-2020), extended in 2026:
%   * A4 paper, XCharter text font, coloured section headings with a rule;
%   * \cvheader, \cvsection, \cventry, \cvdetail, \cvdated for the new layout;
%   * the original environments (phd, degree, infn, postdoc, research, education, ...)
%     are kept unchanged, so older files (reduced_cv.tex, cv_wo_publications.tex, ...) still compile.
% Options:  letterpaper (default a4paper), nocolor (black headings)
% ---------------------------------------------------------------------------
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{cv}[2026/11/20 v2.0 CV class]

\newif\ifcv@color \cv@colortrue
\def\cv@paper{a4paper}
\DeclareOption{letterpaper}{\def\cv@paper{letterpaper}}
\DeclareOption{nocolor}{\cv@colorfalse}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[11pt,\cv@paper]{article}

\pagestyle{empty}

\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage[sups]{XCharter}          % text font (TeX Live: xcharter)
\RequirePackage[scaled=.9]{sourcesanspro}% sans for labels; \sffamily
\RequirePackage{microtype}
\RequirePackage{tabto}
\RequirePackage{changepage}
\RequirePackage[dvipsnames]{xcolor}
\RequirePackage{enumitem}
\RequirePackage{tabularx}
\RequirePackage{fontawesome5}
\RequirePackage{needspace}

\ifcv@color
  \definecolor{cvaccent}{HTML}{3730A3}   % indigo, as on the website
  \definecolor{cvmuted}{HTML}{55595F}
\else
  \definecolor{cvaccent}{gray}{0}
  \definecolor{cvmuted}{gray}{.3}
\fi

% hyperref is loaded last by the document (after biblatex); colours set here
\AtBeginDocument{\@ifpackageloaded{hyperref}{\hypersetup{colorlinks, urlcolor=cvaccent, linkcolor=cvaccent, citecolor=cvaccent, pdfauthor={Giovanni Aric\`o}}}{}}

% journals (kept for older .bib entries that use these macros)
\newcommand{\nat}{Nature}
\newcommand{\apjs}{Astrophysical Journal, Supplement}
\newcommand{\apss }{Astrophysics and Space Science}
\newcommand{\physrep}{Physics Reports}
\newcommand{\pasj}{Publications of the ASJ}
\newcommand{\aj}{Astronomical Journal}
\newcommand{\aap}{Astronomy and Astrophysics}
\newcommand{\araa}{ Annual Review of Astron and Astrophysics}
\newcommand{\apj}{The Astrophysical Journal}
\newcommand{\apjl}{The Astrophysical Journal Letters}
\newcommand{\mnras}{Monthly Notices of the Royal Astronomical Society}
\newcommand{\prd}{Phys. Rev. D Physical Review D: Particles, Fields, Gravitation \& Cosmology}
\newcommand{\prl}{Phys. Rev. Lett. Physical Review Letters}
\newcommand{\jcap}{Journal of Cosmology and Astroparticle Physics}
\newcommand{\pasp}{Publications of the Astronomical Society of the Pacific }

\setlength{\parindent}{0pt}
\setlength{\parskip}{0pt}
\setlist{nosep, leftmargin=1.1em, labelsep=.5em, itemsep=.28\baselineskip}
\setlist[itemize]{label={\color{cvaccent}\small\textbullet}}

% ===========================================================================
% New layout (2026)
% ===========================================================================
\newlength{\cvdatewidth}\setlength{\cvdatewidth}{6.6em}
\newlength{\cvgap}\setlength{\cvgap}{1.1em}

% \cvheader{Name}{Title line}{contact line}
\newcommand{\cvheader}[3]{%
  {\fontsize{24}{28}\selectfont\bfseries #1\par}\vspace{3pt}
  {\large\color{cvaccent}#2\par}\vspace{5pt}
  {\small\sffamily\color{cvmuted}#3\par}\vspace{8pt}
  {\color{cvaccent}\rule{\linewidth}{1.2pt}}\par\vspace{2pt}}

% \cvcontact{icon}{text}{url} — one item of the contact line
\newcommand{\cvcontact}[3]{\mbox{\textcolor{cvaccent}{#1}\,\href{#3}{\textcolor{cvmuted}{#2}}}\hspace{1.1em}}

% \cvsection{Title}
\newcommand{\cvsection}[1]{%
  \par\addvspace{11pt}\needspace{5\baselineskip}%
  {\sffamily\bfseries\normalsize\color{cvaccent}\textls[70]{\MakeUppercase{#1}}}%
  \par\nopagebreak\vspace{-4pt}{\color{cvaccent!35}\rule{\linewidth}{.5pt}}\par\nopagebreak\vspace{2pt}}

% \cvsubsection{Title}
\newcommand{\cvsubsection}[1]{\par\addvspace{6pt}\needspace{4\baselineskip}{\sffamily\bfseries\small\color{cvmuted}\MakeUppercase{#1}}\par\nopagebreak\vspace{2pt}}

% \cventry{dates}{title}{place}{details} — dated block (details may be empty)
\newcommand{\cventry}[4]{%
  \par\addvspace{5pt}\noindent
  \begin{tabularx}{\linewidth}{@{}>{\raggedright\small\sffamily\leavevmode\color{cvmuted}}p{\cvdatewidth}@{\hspace{\cvgap}}X@{}}
    #1 & \textbf{#2}\ifx\relax#3\relax\else\newline #3\fi
         \ifx\relax#4\relax\else\newline{\small #4}\fi
  \end{tabularx}\par}

% \cvdated{dates}{text} — one line with a date column (lists of visits, grants, ...)
\newcommand{\cvdated}[2]{%
  \par\addvspace{2pt}\noindent
  \begin{tabularx}{\linewidth}{@{}>{\raggedright\small\sffamily\leavevmode\color{cvmuted}}p{\cvdatewidth}@{\hspace{\cvgap}}X@{}}
    #1 & #2
  \end{tabularx}\par}

% \begin{cvtable}{column spec} ... \end{cvtable} — full-width table aligned with the text, e.g.
%   \begin{cvtable}{@{}l X r@{}} \cvth{Role} & \cvth{Project} & \cvth{Hours}\\ ... \end{cvtable}
\newenvironment{cvtable}[1]{\par\addvspace{3pt}\noindent\small\renewcommand{\arraystretch}{1.18}\tabularx{\linewidth}{#1}}{\endtabularx\par}
\newcommand{\cvth}[1]{{\sffamily\scriptsize\bfseries\color{cvmuted}\MakeUppercase{#1}}}

% \cvlabel{Label}{text} — "Label: text" line inside an entry
\newcommand{\cvlabel}[2]{{\color{cvmuted}#1:}~#2}

% indented list aligned with the text column of \cventry
\newenvironment{cvlist}{\begin{itemize}[leftmargin=\dimexpr\cvdatewidth+\cvgap+1em\relax]}{\end{itemize}}

% ===========================================================================
% Original environments (Hannah W. Richards' class), unchanged
% ===========================================================================
\def \spacing {1.in}
\def \rightedge {0.5in}
\def \tabspace {2.2in}

\newenvironment{education}[7]
    {\textit{#1}--\textit{#2} \tabto{\spacing}\textbf{Degree:}\tabto{\tabspace}#3 in #4\\
    \tabto{\spacing}\tabto{\tabspace}#5, #6\\
    \tabto{\spacing}\textit{Final Grade}\tabto{\tabspace}#7
    \begin{adjustwidth}{\spacing}{\rightedge}
    }
    {\end{adjustwidth}
    }

\newenvironment{phd}[3]
   {\textit{#1}--\textit{#2}\tabto{\spacing}\textbf{PhD} in #3\\
   }

\newenvironment{infn}[3]
{\textit{#1}--\textit{#2}\tabto{\spacing}\textbf{Senior Research Fellow}\\
}

\newenvironment{postdoc}[3]
{\textit{#1}--\textit{#2}\tabto{\spacing}\textbf{Postdoctoral Researcher}\\
}

\newenvironment{degree}[4]
   {\textit{#1}--\textit{#2}\tabto{\spacing}\textbf{#3 Degree} in #4\\
    }

\newenvironment{research}[3]
    {\textit{#1} - \textit{#2} \tabto{\spacing}\textbf{Project:} #3\\
    }

\newenvironment{old_phd}[5]
   {\textit{#1}--\textit{#2}\tabto{\spacing}\textbf{PhD} in #3\\
    \tabto{\spacing}#4, #5\\
    \begin{adjustwidth}{\spacing}{\rightedge}
    }
    {\end{adjustwidth}
    }

\newenvironment{old_degree}[7]
   {\textit{#1}--\textit{#2}\tabto{\spacing}\textbf{#3 Degree} in #4\\
    \tabto{\spacing}#5, #6\\
    \tabto{\spacing}Final Grade #7\\
    \begin{adjustwidth}{\spacing}{\rightedge}
    }
    {\end{adjustwidth}
    }

\newenvironment{old_research}[5]
    {\textit{#1} - \textit{#2} \tabto{\spacing}\textbf{Project:}\tabto{\tabspace}#3\\
    \tabto{\spacing}#4\\
    \tabto{\spacing}#5
    \begin{adjustwidth}{\spacing}{\rightedge}
    }
    {
    \end{adjustwidth}
    \vspace{0.2in}
    }

\newenvironment{research_exp}[5]
    {\textit{#1}---\tabto{\spacing}\textbf{Project:}\tabto{\tabspace}#3\\
    \textit{#2}\tabto{\spacing}\textbf{Where:}\tabto{\tabspace}#4\\
    \tabto{\spacing}\textbf{Advisor:}\tabto{\tabspace}#5
    \begin{adjustwidth}{\spacing}{\rightedge}
    \textbf{Contributions:}
    }
    {
    \end{adjustwidth}
    \vspace{0.2in}
    }

%    begin, end, position, where
\newenvironment{employment}[4]
    {\textit{#1}---\tabto{\spacing}\textbf{Position:}\tabto{\tabspace}#3\\
    \textit{#2}\tabto{\spacing}\textbf{Where:}\tabto{\tabspace}#4\\
    \begin{adjustwidth}{\spacing}{\rightedge}
    }
    {
    \end{adjustwidth}
    \vspace{0.2in}
    }
