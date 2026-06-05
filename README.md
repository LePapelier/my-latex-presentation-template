# My LaTeX Presentation Template

A Beamer-based LaTeX presentation template with a custom class (`my_presentation.cls`) featuring:

- Pastel rainbow title page with diagonal stripes
- Per-section colour cycling (blue → pink → orange → green)
- Auto-generated table-of-contents slides at each section/subsection
- Custom `tcolorbox` theorem environments (definition, theorem, lemma, corollary, example, proof)
- Clean footline with author / section / page number
- Appendix with hidden frame counter

## Quick start

```bash
make        # builds build/main.pdf
make clean  # removes build artefacts
```

Requires: `pdflatex`, `biber`, and a standard TeX Live / MacTeX installation.

## File structure

```
main.tex                   ← entry point (edit title, author, sections here)
preamble.tex               ← package imports and appendix logic
my_presentation.cls        ← custom Beamer class (theme, colours, environments)
Makefile                   ← build script

macros/
  all_macros.sty           ← loads all macro files
  abbreviations.tex        ← \ie, \eg, \wrt, …
  maths.tex                ← sets, relations, number sets, closures
  logic.tex                ← propositional logic, LTL, modal logic

assets/
  definitions/example.tex  ← reusable definition blocks
  lemmas/example.tex       ← reusable lemma blocks
  theorems/example.tex     ← reusable theorem blocks
  examples/example.tex     ← reusable example blocks
  figures/example.tex      ← reusable TikZ figures
  images/logos/            ← supervisor and institute icons

appendices/
  additional.tex           ← appendix frames (not counted in total)

references.bib             ← BibTeX bibliography
```

## How to use

### Metadata

```latex
\title{Your Title}
\subtitle{Optional Subtitle}   % omit to hide
\author{Your Name}
\supervisor{Supervisor Name}   % omit to hide
\institute{Your University}
\date{\today}
```

### Sections and frames

Each `\section` automatically triggers a colour change and a TOC slide. Each `\subsection` triggers a sub-TOC slide.

```latex
\section{My Section}
\begin{frame}{Frame title}
  Content here.
\end{frame}
```

### Theorem environments

All environments accept an optional title argument:

```latex
\begin{definition}[Name]  … \end{definition}
\begin{theorem}[Name]     … \end{theorem}
\begin{lemma}[Name]       … \end{lemma}
\begin{corollary}         … \end{corollary}
\begin{example}[Name]     … \end{example}
\begin{proof}[Sketch]     … \end{proof}
\begin{proposition}       … \end{proposition}
\begin{remark}            … \end{remark}
```

### Reusable assets

Store self-contained content in `assets/` and include it with `\input`:

```latex
\begin{frame}{My definition}
  \input{assets/definitions/my_def}
\end{frame}
```

### Overlays

```latex
\item<+->        % appears one by one
\pause           % manual pause
\only<2>{…}      % visible on slide 2 only
\visible<3->{…}  % visible from slide 3 onwards
```

### Appendix

Frames after `\appendix` do not count towards the total frame number shown in the footline.

```latex
\appendix
\input{appendices/additional}
```

### Adding macros

Add new macros to the appropriate file in `macros/` and make sure it is `\input`-ted from `macros/all_macros.sty`.

## Customisation

### Colours

The four pastel palettes cycle automatically per section. To add or modify palettes, edit the `pastelXY` colour definitions in `my_presentation.cls`.

### Logos

Replace `assets/images/logos/glasses-icon.pdf` (supervisor icon) and `assets/images/logos/institute-icon.pdf` (institute icon) with your own. Any PDF or PNG works.
