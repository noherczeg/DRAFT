% =========================================================================
% DRAFT v1.1 — Custom A4 Print Manual Class (XeLaTeX)
% File: build/latex/draft-manual.cls
% =========================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{draft-manual}[2026/12/25 v1.1 DRAFT Workbench Manual Class]

% Base class: two-sided book on A4, 10pt body text
\LoadClass[a4paper,10pt,twoside,openright]{book}

% --- CORE PACKAGES ---
\RequirePackage[
  a4paper,
  inner=22mm,     % Extra gutter for ~800-page binding
  outer=15mm,
  top=18mm,
  bottom=18mm,
  headheight=14pt,
  headsep=6mm,
  footskip=8mm
]{geometry}

\RequirePackage{fontspec}
\RequirePackage{microtype}
\RequirePackage{xcolor}
\RequirePackage{graphicx}
\RequirePackage{booktabs}
\RequirePackage{tabularx}
\RequirePackage{longtable}
\RequirePackage{enumitem}
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}
\RequirePackage[most]{tcolorbox}
\RequirePackage{hyperref}

% --- TYPOGRAPHY (Clean Sans + Mono for Workbench Readability) ---
\setmainfont{Liberation Sans}[
  BoldFont = Liberation Sans Bold,
  ItalicFont = Liberation Sans Italic,
  BoldItalicFont = Liberation Sans Bold Italic
]
\setmonofont{Liberation Mono}[Scale=0.88]

\setlength{\parindent}{0pt}
\setlength{\parskip}{5pt}
\setlist{nosep, leftmargin=1.5em}

% --- PRINT-SAFE COLOR PALETTE (Matches inside-cover-ref.tex) ---
\definecolor{draftdark}{HTML}{1A1A1A}
\definecolor{draftmuted}{HTML}{555555}
\definecolor{factred}{HTML}{B71C1C}
\definecolor{factbg}{HTML}{FFEBEE}
\definecolor{stdblue}{HTML}{0D47A1}
\definecolor{stdbg}{HTML}{E3F2FD}
\definecolor{methodgreen}{HTML}{1B5E20}
\definecolor{methodbg}{HTML}{E8F5E9}
\definecolor{scaffamber}{HTML}{E65100}
\definecolor{scaffbg}{HTML}{FFF3E0}
\definecolor{whybg}{HTML}{F5F5F5}

\hypersetup{
  colorlinks=true,
  linkcolor=draftdark,
  urlcolor=stdblue,
  pdfborder={0 0 0}
}

% --- METADATA COMMANDS ---
\newcommand{\@volumetitle}{Volume I: Local Survival, Standards \& Labor Surplus}
\newcommand{\volumetitle}[1]{\renewcommand{\@volumetitle}{#1}}

% --- RUNNING HEADERS & FOOTERS ---
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0.6pt}
\renewcommand{\footrulewidth}{0.4pt}

% Even pages (Left): Page # | Volume Title
\fancyhead[LE]{\textbf{\thepage} \quad \textcolor{draftmuted}{\small\@volumetitle}}
% Odd pages (Right): Current Part/Section | Page #
\fancyhead[RO]{\textcolor{draftmuted}{\small\nouppercase{\rightmark}} \quad \textbf{\thepage}}

% Footers: Anti-dogma & SI reminder on every spread
\fancyfoot[LE,RO]{\scriptsize\texttt{DRAFT v1.1 (DRAFT Remains A First Try)}}
\fancyfoot[LO,RE]{\scriptsize\texttt{STRICT SI ONLY}}

% Plain style for chapter/part opening pages
\fancypagestyle{plain}{
  \fancyhf{}
  \renewcommand{\headrulewidth}{0pt}
  \renewcommand{\footrulewidth}{0.4pt}
  \fancyfoot[C]{\textbf{\thepage}}
}

% --- SECTION HEADING STYLES ---
\titleformat{\chapter}[display]
  {\normalfont\bfseries\color{draftdark}}
  {\colorbox{draftdark}{\textcolor{white}{\small\texttt{\ PART \thechapter\ }}}}
  {6pt}
  {\LARGE}
  [\vspace{2pt}\titlerule]
\titlespacing*{\chapter}{0pt}{-10pt}{16pt}

\titleformat{\section}
  {\normalfont\Large\bfseries\color{draftdark}}
  {\thesection}
  {0.8em}
  {}
  [\vspace{1pt}\color{draftmuted}\titlerule]
\titlespacing*{\section}{0pt}{14pt}{6pt}

\titleformat{\subsection}
  {\normalfont\large\bfseries\color{draftdark}}
  {\thesubsection}
  {0.6em}
  {}
\titlespacing*{\subsection}{0pt}{10pt}{4pt}

% --- EPISTEMOLOGICAL CALLOUT BOXES ---
% Base style shared across all callouts
\tcbset{
  draftbox/.style={
    enhanced,
    breakable,
    sharp corners,
    boxrule=0pt,
    leftrule=3.5pt,
    top=5pt,
    bottom=5pt,
    left=8pt,
    right=8pt,
    before skip=8pt,
    after skip=8pt,
    fonttitle=\bfseries\small\ttfamily,
    coltitle=white,
    attach boxed title to top left={yshift=-2mm, xshift=4mm},
    boxed title style={sharp corners, boxrule=0pt, top=1pt, bottom=1pt, left=4pt, right=4pt}
  }
}

% 1. [FACT] — Non-negotiable empirical law
\newtcolorbox{factbox}[1][]{
  draftbox,
  colback=factbg,
  colframe=factred,
  colbacktitle=factred,
  title={[FACT] EMPIRICAL LAW / HARD LIMIT},
  #1
}

% 2. [STD] — Locked global compatibility standard
\newtcolorbox{stdbox}[1][]{
  draftbox,
  colback=stdbg,
  colframe=stdblue,
  colbacktitle=stdblue,
  title={[STD] LOCKED GLOBAL STANDARD},
  #1
}

% 3. [METHOD] — Provisional engineering recipe
\newtcolorbox{methodbox}[1][]{
  draftbox,
  colback=methodbg,
  colframe=methodgreen,
  colbacktitle=methodgreen,
  title={[METHOD] PROVISIONAL WORKFLOW (IMPROVE LOCALLY)},
  #1
}

% 4. [SCAFFOLDING] — Temporary bootstrap (7.1, 7.3, 10.7 ONLY)
\newtcolorbox{scaffoldingbox}[1][]{
  draftbox,
  boxrule=1pt,
  leftrule=4pt,
  colback=scaffbg,
  colframe=scaffamber,
  colbacktitle=scaffamber,
  title={[SCAFFOLDING] BUILD MINIMUM VIABLE VERSION ONLY — DO NOT SCALE},
  #1
}

% 5. Mandatory "Why This Rule Exists" Note
\newtcolorbox{whynote}{
  enhanced,
  breakable,
  sharp corners,
  boxrule=0pt,
  leftrule=2.5pt,
  colback=whybg,
  colframe=draftdark,
  top=4pt,
  bottom=4pt,
  left=8pt,
  right=8pt,
  before skip=4pt,
  after skip=8pt,
  fontupper=\small
}

% 6. Diagram-Spec Placeholder (Renders cleanly until final SVG/PDF is linked)
\newtcolorbox{diagramspec}[1]{
  enhanced,
  sharp corners,
  borderline={0.8pt}{0pt}{draftmuted, dashed},
  colback=white,
  colframe=white,
  top=6pt,
  bottom=6pt,
  left=8pt,
  right=8pt,
  before skip=10pt,
  after skip=10pt,
  title={\texttt{DIAGRAM PLACEHOLDER: #1}},
  coltitle=draftdark,
  colbacktitle=whybg,
  fonttitle=\bfseries\footnotesize
}
