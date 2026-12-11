% =============================================================================
%  ustp-thesis.cls
%  Thesis manuscript class for the University of Science and Technology of
%  Southern Philippines (USTP) – College of Engineering and Architecture.
%
%  Derived from:
%    maththesis.cls  – Julius V. Benitez, MSU-IIT (2009)
%    thesis.tex / commands.tex – Engr. Jodie Rey D. Fernandez and
%                                Engr. Venz Joshua Nolasco, USTP-CDO (2025)
%
%  Everything that controls *formatting* lives here. Students should only need
%  to edit the files under setup/, frontmatter/, chapters/ and backmatter/.
%
%  Class options
%    times      Use Times-like text and math fonts instead of Computer Modern.
%    Paper size is A4 (210 x 297 mm). Other standard report options pass through.
% =============================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ustp-thesis}[2026/12/09 v2.0 USTP thesis manuscript class]

% -----------------------------------------------------------------------------
% 1. Options
% -----------------------------------------------------------------------------
\newif\ifustp@times
\DeclareOption{times}{\ustp@timestrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{report}}
\ProcessOptions\relax

\LoadClass[12pt,a4paper]{report}

% -----------------------------------------------------------------------------
% 2. Packages
% -----------------------------------------------------------------------------
% Page layout and spacing
\RequirePackage[a4paper,left=1.5in,top=1.5in,right=1in,bottom=1in,headheight=15pt]{geometry}
\RequirePackage{setspace}
\RequirePackage{fancyhdr}
\RequirePackage{indentfirst}
\RequirePackage{ragged2e}

% Fonts
\ifustp@times
  \RequirePackage{mathptmx}
\fi
\RequirePackage[T1]{fontenc}
\RequirePackage{textcomp}

% Mathematics
\RequirePackage[reqno]{amsmath}
\RequirePackage{amssymb,amsfonts,mathrsfs}

% Figures
\RequirePackage{graphicx}
\RequirePackage{float}
\RequirePackage{caption}
\RequirePackage{subcaption}
\RequirePackage{eso-pic}
\RequirePackage{xcolor}

% Tables
\RequirePackage{array}
\RequirePackage{booktabs}
\RequirePackage{longtable}
\RequirePackage{tabularx}
\RequirePackage{multirow}
\RequirePackage{makecell}
\RequirePackage{colortbl}
\RequirePackage{hhline}
\RequirePackage{adjustbox}
\RequirePackage{pdflscape}

% Lists, utilities
\RequirePackage{enumitem}
\RequirePackage{etoolbox}
\RequirePackage[titles]{tocloft}

% Citations: APA 7 author–year (supports \cite, \citep, \citet)
\RequirePackage[natbibapa]{apacite}

% Hyperlinks (must be loaded late)
\RequirePackage[hidelinks,bookmarksnumbered]{hyperref}

% -----------------------------------------------------------------------------
% 3. Paragraph and spacing defaults
% -----------------------------------------------------------------------------
\setlength{\parindent}{0.5in}
\raggedbottom
\setcounter{secnumdepth}{3}   % 1.1.1  numbered
\setcounter{tocdepth}{2}      % show up to 1.1 in the Table of Contents
\setlength{\LTleft}{0pt}
\setlength{\LTright}{\fill}  % long tables flush left
\renewcommand{\arraystretch}{1.2}
\setlist[itemize,enumerate]{nosep, leftmargin=*, labelindent=\parindent}

% -----------------------------------------------------------------------------
% 4. Thesis metadata  (set in setup/metadata.tex)
% -----------------------------------------------------------------------------
\newcommand*{\ustp@field}[1]{%
  \expandafter\newcommand\csname #1\endcsname[1]{\csgdef{ustp@#1}{##1}}%
  \csgdef{ustp@#1}{\textbf{[#1]}}}
\ustp@field{thesistitle}
\ustp@field{papertype}
\ustp@field{degree}
\ustp@field{department}
\ustp@field{college}
\ustp@field{university}
\ustp@field{city}
\ustp@field{adviser}
\ustp@field{dean}
\ustp@field{deantitle}
\ustp@field{submissiondate}
\ustp@field{defensedate}
\ustp@field{authorshipdate}
\ustp@field{examgrade}
\ustp@field{approvalheader}
\csgdef{ustp@approvalheader}{}

% Read-only accessors for use inside chapters, e.g. \printthesistitle
\newcommand*{\printthesistitle}{\csuse{ustp@thesistitle}}
\newcommand*{\printdegree}{\csuse{ustp@degree}}
\newcommand*{\printadviser}{\csuse{ustp@adviser}}

% ---- Authors: \addauthor[Role]{FULL NAME} ------------------------------------
\newcounter{ustp@nauthors}
\newcommand*{\addauthor}[2][Research Member]{%
  \stepcounter{ustp@nauthors}%
  \csgdef{ustp@author@\arabic{ustp@nauthors}}{#2}%
  \csgdef{ustp@role@\arabic{ustp@nauthors}}{#1}}

% ---- Panel: \panelchair{NAME}, \addpanelmember{NAME} ------------------------
\ustp@field{panelchair}
\newcounter{ustp@npanel}
\newcommand*{\addpanelmember}[1]{%
  \stepcounter{ustp@npanel}%
  \csgdef{ustp@panel@\arabic{ustp@npanel}}{#1}}

% ---- Generic loop: \ustp@forcount{<counter>}{<body using \ustp@i>} -----------
\newcount\ustp@i
\newcommand{\ustp@forcount}[2]{%
  \ustp@i=0
  \def\ustp@body{#2}%
  \def\ustp@iterate{%
    \ifnum\ustp@i<\value{#1}%
      \advance\ustp@i by 1
      \ustp@body
      \expandafter\ustp@iterate
    \fi}%
  \ustp@iterate}

% "A, B, C and D" – used in the approval sheet
\newcommand*{\ustp@authorsinline}{%
  \ustp@forcount{ustp@nauthors}{%
    \textbf{\csuse{ustp@author@\the\ustp@i}}%
    \ifnum\numexpr\value{ustp@nauthors}-\ustp@i\relax>1 , \fi
    \ifnum\numexpr\value{ustp@nauthors}-\ustp@i\relax=1 { and }\fi}}

% One author per line – used in the title page
\newcommand*{\ustp@authorsstacked}{%
  \ustp@forcount{ustp@nauthors}{%
    \textbf{\csuse{ustp@author@\the\ustp@i}}\par}}

% Two-column signature block: \ustp@signature{<name>}{<role>}
\newcommand*{\ustp@signature}[2]{%
  \begin{minipage}[t]{0.46\textwidth}\centering
    \underline{\textbf{#1}}\\ #2
  \end{minipage}}

% -----------------------------------------------------------------------------
% 5. Page styles
%    Front matter : roman numerals, bottom centre
%    Main matter  : arabic numerals, top right (chapter openings included)
% -----------------------------------------------------------------------------
\renewcommand{\headrulewidth}{0pt}
\renewcommand{\footrulewidth}{0pt}
\fancypagestyle{ustp@front}{\fancyhf{}\fancyfoot[C]{\thepage}}
\fancypagestyle{ustp@main}{\fancyhf{}\fancyhead[R]{\thepage}}

\newcommand{\frontmatter}{%
  \clearpage
  \pagenumbering{roman}%
  \pagestyle{ustp@front}%
  \let\ps@plain\ps@ustp@front}

\newcommand{\mainmatter}{%
  \clearpage
  \pagenumbering{arabic}%
  \pagestyle{ustp@main}%
  \let\ps@plain\ps@ustp@main
  \doublespacing}

\newcommand{\backmatter}{%
  \clearpage
  \singlespacing}

% -----------------------------------------------------------------------------
% 6. Headings
% -----------------------------------------------------------------------------
\renewcommand{\contentsname}{TABLE OF CONTENTS}
\renewcommand{\listtablename}{LIST OF TABLES}
\renewcommand{\listfigurename}{LIST OF FIGURES}
\renewcommand{\bibname}{REFERENCES}
\renewcommand{\appendixname}{APPENDIX}

% Numbered chapter:  CHAPTER 1 / INTRODUCTION
\renewcommand{\@makechapterhead}[1]{%
  \begingroup\singlespacing
  {\centering\normalfont\bfseries
   \ifnum\c@secnumdepth>\m@ne CHAPTER \thechapter\par\nobreak\vskip 12\p@\fi
   \interlinepenalty\@M #1\par\nobreak}%
  \vskip 24\p@
  \endgroup}

% Unnumbered chapter (prelims, references, appendices)
\renewcommand{\@makeschapterhead}[1]{%
  \begingroup\singlespacing
  {\centering\normalfont\bfseries\interlinepenalty\@M #1\par\nobreak}%
  \vskip 24\p@
  \endgroup}

\renewcommand{\section}{\@startsection{section}{1}{\z@}%
  {2ex \@plus 0.5ex}{1ex}{\normalfont\bfseries}}
\renewcommand{\subsection}{\@startsection{subsection}{2}{\z@}%
  {2ex \@plus 0.5ex}{1ex}{\normalfont\bfseries}}
\renewcommand{\subsubsection}{\@startsection{subsubsection}{3}{\z@}%
  {2ex \@plus 0.5ex}{1ex}{\normalfont\bfseries\itshape}}

% \prelimchapter{TITLE}  – unnumbered chapter that also goes into the TOC
\newcommand{\prelimchapter}[1]{%
  \chapter*{#1}%
  \phantomsection
  \addcontentsline{toc}{chapter}{#1}}

% -----------------------------------------------------------------------------
% 7. Table of contents and lists
% -----------------------------------------------------------------------------
\renewcommand{\cftchapfont}{\bfseries}
\renewcommand{\cftchappagefont}{\mdseries}
\renewcommand{\cftchappresnum}{Chapter~}
\renewcommand{\cftchapaftersnum}{.}
\renewcommand{\cftchapdotsep}{\cftdotsep}
\setlength{\cftbeforechapskip}{0.5em}
\setlength{\cftbeforesecskip}{0.3em}
\setlength{\cftbeforesubsecskip}{0.2em}
\newlength{\ustp@tocindent}
\settowidth{\ustp@tocindent}{\cftchapfont\cftchappresnum 9\cftchapaftersnum\quad}
\setlength{\cftchapnumwidth}{\ustp@tocindent}
\setlength{\cftsecindent}{\ustp@tocindent}
\setlength{\cftsecnumwidth}{2.6em}
\setlength{\cftsubsecindent}{\dimexpr\ustp@tocindent+2.6em\relax}
\setlength{\cftsubsecnumwidth}{3.4em}

\setlength{\cftbeforefigskip}{0.6em}
\setlength{\cftbeforetabskip}{0.6em}
\setlength{\cftfigindent}{0pt}
\setlength{\cfttabindent}{0pt}
\setlength{\cftfignumwidth}{4em}
\setlength{\cfttabnumwidth}{4em}

% List of Equations
\newlistof[chapter]{eqlist}{loe}{LIST OF EQUATIONS}
\setlength{\cfteqlistindent}{0pt}
\setlength{\cfteqlistnumwidth}{4em}
\setlength{\cftbeforeeqlistskip}{0.6em}

% \eqlistentry{Description}  – put inside the equation, after \label
\newcommand{\eqlistentry}[1]{%
  \addcontentsline{loe}{eqlist}{\protect\numberline{\theequation}#1}}
\let\myequation\eqlistentry   % backward compatibility with the old template

% Column header placed above each list
\newcommand*{\ustp@listheader}[1]{%
  \noindent\textbf{No.}\hfill\textbf{#1}\hfill\textbf{Page No.}\par\medskip}

\renewcommand{\tableofcontents}{%
  \prelimchapter{\contentsname}%
  \begingroup\singlespacing
  \noindent\hfill\textbf{Page No.}\par\medskip
  \@starttoc{toc}\endgroup}
\renewcommand{\listoftables}{%
  \prelimchapter{\listtablename}%
  \begingroup\singlespacing\ustp@listheader{Table}\@starttoc{lot}\endgroup}
\renewcommand{\listoffigures}{%
  \prelimchapter{\listfigurename}%
  \begingroup\singlespacing\ustp@listheader{Figure}\@starttoc{lof}\endgroup}
\renewcommand{\listofeqlist}{%
  \prelimchapter{LIST OF EQUATIONS}%
  \begingroup\singlespacing\ustp@listheader{Equation}\@starttoc{loe}\endgroup}
\let\listofequations\listofeqlist

% -----------------------------------------------------------------------------
% 8. Captions (APA 7th edition)
%    Bold label on its own line, italic title below, both flush left,
%    placed ABOVE the figure or table.
% -----------------------------------------------------------------------------
\captionsetup{
  labelfont=bf, textfont=it, labelsep=newline,
  justification=raggedright, singlelinecheck=false,
  font={normalsize,singlespacing}, skip=6pt}
\captionsetup[table]{position=above}
\captionsetup[figure]{position=above}
\captionsetup[sub]{labelsep=space, textfont=up, font=small}

% \apanote{text}              ->  Note. text
% \apaspecificnote{a}{text}   ->  ^a text
% \apapvalue{.05}             ->  * p < .05
\newcommand{\apanote}[1]{%
  \par\vspace{0.5\baselineskip}%
  \begin{flushleft}\small\textit{Note.}~#1\end{flushleft}}
\newcommand{\apaspecificnote}[2]{%
  \par\begin{flushleft}\small$^{#1}$#2\end{flushleft}}
\newcommand{\apapvalue}[1]{%
  \par\begin{flushleft}\small$^{*}$\textit{p} $<$ #1\end{flushleft}}

% -----------------------------------------------------------------------------
% 9. Front-matter pages
% -----------------------------------------------------------------------------
% ---- Title page -------------------------------------------------------------
\newcommand{\maketitlepage}{%
  \begin{titlepage}
  \phantomsection\addcontentsline{toc}{chapter}{TITLE PAGE}%
  \singlespacing\centering
  {\bfseries\MakeUppercase{\csuse{ustp@thesistitle}}\par}
  \vfill
  An \csuse{ustp@papertype}\\
  Presented to the\\
  Faculty of the \csuse{ustp@department}\\
  \csuse{ustp@university}\\
  \csuse{ustp@city}\par
  \vfill
  In Partial Fulfillment\\
  of the Requirements for the Degree of\\
  \textbf{\MakeUppercase{\csuse{ustp@degree}}}\par
  \vfill
  \ustp@authorsstacked
  \vspace{2\baselineskip}
  \MakeUppercase{\csuse{ustp@submissiondate}}\par
  \end{titlepage}%
  \setcounter{page}{2}}% the approval sheet is page ii

% ---- Approval sheet ---------------------------------------------------------
\newcommand{\makeapprovalsheet}{%
  \prelimchapter{APPROVAL SHEET}%
  \ifdefempty{\ustp@approvalheader}{}{%
    \AddToShipoutPictureBG*{%
      \AtPageUpperLeft{%
        \raisebox{-\height}{\makebox[\paperwidth]{%
          \raisebox{-0.35in}{%
            \includegraphics[width=0.78\paperwidth]{\ustp@approvalheader}}}}}}}%
  \begingroup\singlespacing\small\setlength{\parindent}{0pt}%
  This \csuse{ustp@papertype} entitled:
  \textit{\MakeUppercase{\csuse{ustp@thesistitle}}}, prepared and submitted by
  \ustp@authorsinline\ in partial fulfillment of the requirements for the degree
  \textbf{\MakeUppercase{\csuse{ustp@degree}}} has been examined and approved.
  \par\vspace{1.5em}
  \begin{flushright}
    \underline{\textbf{\csuse{ustp@adviser}}}\\ Adviser
  \end{flushright}
  \vspace{0.25em}
  \rule{\textwidth}{0.6pt}
  \begin{center}\textbf{PANEL OF EXAMINERS}\end{center}
  Approved by the committee on Oral Examination with a grade of
  \textbf{\underline{\csuse{ustp@examgrade}}}.
  \par\vspace{2em}
  {\centering
   \ustp@signature{\csuse{ustp@panelchair}}{Chair}\par\vspace{2em}%
   \ustp@forcount{ustp@npanel}{%
     \ustp@signature{\csuse{ustp@panel@\the\ustp@i}}{Member}%
     \ifodd\ustp@i
       \ifnum\ustp@i<\value{ustp@npanel}\hfill\fi
     \else\par\vspace{2em}\fi}%
   \par}
  \vspace{2em}
  Approved and accepted in partial fulfillment of the requirements for the degree
  \textbf{\MakeUppercase{\csuse{ustp@degree}}}.
  \par\vspace{2em}
  Approved:\par\vspace{2em}
  \underline{\textbf{\csuse{ustp@dean}}}\\ \csuse{ustp@deantitle}
  \par\vspace{1.5em}
  \underline{\csuse{ustp@defensedate}}\\ Date of Final Defense
  \par\endgroup}

% ---- Abstract ---------------------------------------------------------------
% \begin{abstract} ... \end{abstract}  then  \keywords{a, b, c}
\renewenvironment{abstract}{%
  \prelimchapter{ABSTRACT}\begingroup\doublespacing}{\par\endgroup}
\newcommand{\keywords}[1]{%
  \par\bigskip\begingroup\singlespacing\noindent
  \textbf{Keywords:} \textit{#1}\par\endgroup}

% ---- Dedication / Acknowledgment -------------------------------------------
\newenvironment{dedication}{%
  \prelimchapter{DEDICATION}\begingroup\onehalfspacing}{\par\endgroup}
\newenvironment{acknowledgment}{%
  \prelimchapter{ACKNOWLEDGMENT}\begingroup\onehalfspacing}{\par\endgroup}

% Optional list of abbreviations / notations:
%   \begin{abbreviations} \abbr{CNN}{Convolutional Neural Network} \end{abbreviations}
\newenvironment{abbreviations}[1][LIST OF ABBREVIATIONS]{%
  \prelimchapter{#1}\begingroup\singlespacing
  \begin{longtable}{@{}p{1.4in}p{\dimexpr\textwidth-1.4in-2\tabcolsep\relax}@{}}}%
  {\end{longtable}\endgroup}
\newcommand{\abbr}[2]{\textbf{#1} & #2 \\[4pt]}

% -----------------------------------------------------------------------------
% 10. Back-matter pages
% -----------------------------------------------------------------------------
% ---- References: \makereferences{references/references} ---------------------
\newcommand{\makereferences}[1]{%
  \renewcommand{\bibsection}{\prelimchapter{REFERENCES}}%
  \begingroup\singlespacing
  \setlength{\bibsep}{12pt}%
  \bibliographystyle{apacite}%
  \bibliography{#1}%
  \endgroup}

% ---- Appendices ------------------------------------------------------------
% \startappendices                      (once)
% \appendixsection{GANTT CHART}         (APPENDIX A, B, C, ...)
\newcounter{ustp@appendix}
\newif\ifustp@firstappendix
\newcommand{\startappendices}{%
  \clearpage
  \setcounter{ustp@appendix}{0}%
  \ustp@firstappendixtrue
  \phantomsection
  \addcontentsline{toc}{chapter}{APPENDICES}%
  {\centering\large\bfseries APPENDICES\par}\vspace{12pt}}
\newcommand{\appendixsection}[1]{%
  \ifustp@firstappendix\global\ustp@firstappendixfalse\else\clearpage\fi
  \refstepcounter{ustp@appendix}%
  \phantomsection
  \addcontentsline{toc}{section}{%
    \protect\numberline{}Appendix \Alph{ustp@appendix}. #1}%
  {\centering\bfseries APPENDIX \Alph{ustp@appendix}\par\vspace{6pt}
   \mdseries\MakeUppercase{#1}\par}\vspace{18pt}}
\renewcommand{\theustp@appendix}{\Alph{ustp@appendix}}

% ---- Certificate of Authentic Authorship ------------------------------------
\newcommand{\makeauthorshipcertificate}{%
  \prelimchapter{CERTIFICATE OF AUTHENTIC AUTHORSHIP}%
  \begingroup\onehalfspacing
  I hereby declare that this submission is my own work and, to the best of my
  knowledge, it contains no materials previously published or written by
  another person, nor material which, to a substantial extent, has been
  accepted for the award of any other degree or diploma at USTP or any other
  educational institution, except where due acknowledgement is made in the
  manuscript. Any contribution made to the research by others, with whom I have
  worked at USTP or elsewhere, is explicitly acknowledged in the manuscript.

  I also declare that the intellectual content of this manuscript is the
  product of my own work, except to the extent that assistance from others in
  the project design and conception or in style, presentation and linguistic
  expression is acknowledged.
  \par\vspace{36pt}
  \begingroup\singlespacing\noindent
  \ustp@forcount{ustp@nauthors}{%
    \ustp@signature{\csuse{ustp@author@\the\ustp@i}}%
                   {\csuse{ustp@role@\the\ustp@i}}%
    \ifodd\ustp@i \hfill\else\par\vspace{36pt}\noindent\fi}%
  \par
  \par\vspace{24pt}
  \begin{center}
    \underline{\textbf{\MakeUppercase{\csuse{ustp@authorshipdate}}}}\\ Date
  \end{center}
  \endgroup\endgroup}

% ---- Curriculum vitae -------------------------------------------------------
% \begin{curriculumvitae}{Full Name}
%   \cvitem{Date of Birth}{...}  ...
%   \cvsection{EDUCATIONAL BACKGROUND}
%   \cveducation{Undergraduate}{School}{Address}{Degree}{Year}
% \end{curriculumvitae}
\newif\ifustp@firstcv \ustp@firstcvtrue
\newenvironment{curriculumvitae}[1]{%
  \clearpage
  \ifustp@firstcv
    \global\ustp@firstcvfalse
    \phantomsection\addcontentsline{toc}{chapter}{CURRICULUM VITAE}%
  \fi
  \chapter*{CURRICULUM VITAE}%
  \begingroup\singlespacing
  \noindent\begin{tabular}{@{}p{1.6in}l@{}}
    Name: & \textbf{#1} \\[5pt]}%
  {\end{tabular}\par\endgroup}
\newcommand{\cvitem}[2]{#1: & #2 \\[5pt]}
\newcommand{\cvsection}[1]{%
  \end{tabular}\par\bigskip\noindent\textbf{#1}\par\medskip
  \noindent\begin{tabular}{@{}p{1.6in}p{\dimexpr\textwidth-1.6in-2\tabcolsep\relax}@{}}}
% \cveducation{Level}{School}{Address}{Degree or honors (may be empty)}{Year}
\newcommand{\cveducation}[5]{%
  #1: & #2 \\ & #3 \\ \ifblank{#4}{}{& #4 \\} & #5 \\[10pt]}

\endinput
