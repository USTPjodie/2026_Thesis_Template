# USTP Thesis Manuscript Template (LaTeX)

A LaTeX template for undergraduate and graduate theses at the University of
Science and Technology of Southern Philippines, College of Engineering and
Architecture. It is a restructured version of the original `maththesis.cls` +
`thesis.tex` template (J. V. Benitez; J. R. D. Fernandez and V. J. Nolasco).

All formatting rules live in `ustp-thesis.cls`. Students edit only the content
files.

## Folder structure

```
.
├── main.tex                     # Root file: compile this
├── ustp-thesis.cls              # Class: margins, spacing, headings, TOC, captions, page styles
├── .latexmkrc                   # Build settings (output goes to build/)
├── setup/
│   ├── metadata.tex             # Title, authors, adviser, panel, dean, dates
│   └── macros.tex               # Your own shortcuts and extra packages
├── frontmatter/
│   ├── abstract.tex
│   ├── dedication.tex
│   ├── acknowledgment.tex
│   └── abbreviations.tex        # Optional list of abbreviations/notations
├── chapters/
│   ├── ch1-introduction.tex
│   ├── ch2-review-of-related-literature.tex
│   ├── ch3-methodology.tex
│   ├── ch4-results-and-discussion.tex
│   └── ch5-conclusions-and-recommendations.tex
├── backmatter/
│   ├── appendices.tex           # List of appendices (A, B, C... lettered automatically)
│   ├── appendices/              # Longer appendix bodies, one file each
│   └── curriculum-vitae.tex     # One block per author
├── figures/
│   ├── branding/                # USTP approval-sheet header
│   ├── chapter-2/ … chapter-4/  # One folder per chapter
│   └── appendices/
└── references/
    └── references.bib           # Single BibTeX database
```

## Building

| Tool | How |
|---|---|
| **Overleaf** | Upload the zip as a new project. Main document: `main.tex`. Compiler: pdfLaTeX. |
| **latexmk** | Run `latexmk` in this folder. The PDF goes to `build/main.pdf`. |
| **TeXstudio / manual** | `pdflatex main` → `bibtex main` → `pdflatex main` → `pdflatex main` |

To compile faster while writing, uncomment `\includeonly{...}` in `main.tex`.

## Quick start

1. Fill in `setup/metadata.tex`. The title page, approval sheet, and certificate
   of authentic authorship are generated from it.
2. Write your chapters in `chapters/`. Each chapter already has its standard sections.
3. Put images in `figures/chapter-N/` and reference them without the folder prefix
   `figures/` (it is on the graphics path): `\includegraphics{chapter-3/system-architecture}`.
4. Add references to `references/references.bib`.

## Everyday commands

| Task | Code |
|---|---|
| Citation, parenthetical | `\citep{Chen2022}` → (Chen et al., 2022) |
| Citation, narrative | `\citet{Chen2022}` → Chen et al. (2022) |
| Cross-references | `\figref{fig:x}`, `\tabref{tab:x}`, `\eqnref{eq:x}`, `\appref{app:x}` |
| Add an equation to the List of Equations | `\eqlistentry{Description}` inside the `equation`, after `\label` |
| Table or figure note (APA) | `\apanote{Adapted from ...}` |
| New appendix | `\appendixsection{Title}` in `backmatter/appendices.tex` |
| Draft reminder (red text) | `\todo{...}`. Disable all of them in `setup/macros.tex` before submission. |

Captions follow APA 7: put `\caption` **before** the image or table. The bold
label ("Table 2.1") and the italic title print on separate lines automatically.

### Labels

Use prefixes so references stay readable: `ch:`, `sec:`, `fig:`, `tab:`,
`eq:`, `app:`, all in lowercase-kebab-case, e.g. `fig:system-architecture`.

### File naming

Use lowercase and hyphens, no spaces: `system-architecture.pdf`,
`appendix-c-survey-questionnaire.tex`. Prefer PDF for diagrams and PNG/JPG for photos.

## Class options

```latex
\documentclass{ustp-thesis}                  % Computer Modern, A4 (default)
\documentclass[times]{ustp-thesis}           % Times-like font
```

## Migrating from the old template

| Old | New |
|---|---|
| `thesis.TEX` | `main.tex` |
| `maththesis.cls` + `commands.tex` | `ustp-thesis.cls` |
| `basicinfo.tex` (`\def\title`, `\def\author`, …) | `setup/metadata.tex` (`\thesistitle`, `\addauthor`, …) |
| `titlepage.tex`, `approval.tex`, `caa.tex` | Generated: `\maketitlepage`, `\makeapprovalsheet`, `\makeauthorshipcertificate` |
| `chapter1.tex` … `chapter5.tex` | `chapters/ch1-introduction.tex` … |
| `{\baselineskip=2\baselineskip ... }` around each chapter | Remove it. The main matter is double-spaced automatically. |
| `\caption[Short]{\newline \newline Title}` | `\caption{Title}` |
| `\myequation{...}` after `\end{equation}` | `\eqlistentry{...}` inside the equation (`\myequation` still works) |
| `dominguezcv.tex`, `jumuadcv.tex`, … | `curriculumvitae` blocks in `backmatter/curriculum-vitae.tex` |
| `appendix.tex` with manual "APPENDIX A" headings | `\appendixsection{Title}` (lettered automatically) |
| `subay.bib`, `telemetry.bib`, `BibTex Files/` | One file: `references/references.bib` |
| `fig/`, `figs/`, `figures/`, `app/`, `appendices/` | `figures/chapter-N/`, `figures/appendices/` |
| `\bibliographystyle{apa}` + `natbib` + `apacite` | `apacite` with `natbibapa` (loaded by the class) |

Citation commands (`\cite`, `\citep`, `\citet`) are unchanged, so existing chapter
text can be pasted in directly.

## Notes

- `apacite` implements APA 6 reference formatting, which is very close to APA 7
  for journal articles and conferences. If your department strictly requires APA 7
  reference lists, switch to `biblatex` with `style=apa` and the Biber backend.
- Do not commit `build/` or auxiliary files (`.aux`, `.log`, …). The `.gitignore`
  handles this.
- The cover and spine (`pcover.docx`, `pspine.docx`) are separate from this
  template. Keep them in your own files.
