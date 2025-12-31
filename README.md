# IKS Minor Template

Slides and collateral template for IKS Minor modules built with XeLaTeX/Beamer. The repository ships a ready-to-build deck (`slides.tex`) plus modular preamble files for branding, metadata, and multilingual font support.

## Requirements
- A TeX distribution with XeLaTeX, latexmk, and the packages referenced in `preamble/packages.tex` (TeX Live 2023+ recommended).
- GNU Make (used to orchestrate latexmk).

## Building
```sh
make           # builds slides.pdf via latexmk/xelatex
make clean     # removes latexmk aux files
make clear     # clean + delete slides.pdf
```
Latest compiled deck PDF: [docs/slides.pdf](docs/slides.pdf).
`content.tex` controls which module is compiled. By default it includes `modules/template-options.tex`; point it to another module or make it aggregate multiple inputs as needed.

## Using the Template

- `details.tex`: course/module metadata used on the title slide and footers.
- `modules/`: directory hosting content of modules. create additional modules and either switch `content.tex` or aggregate several files.
- `images/`: figures referenced from slides.

## Features

### Frame Numbering System

The template includes a custom clip-based frame numbering system that allows you to break your presentation into logical sections:

1. Use `\startclip` wherever you want to insert a break in the slide deck to start a new recording. This will:
   - Insert a new title page with auto-incremented clip number
   - Reset the frame numbering for that clip
   - Show the correct frame count denominator for each clip

2. The frame numbering in the footer shows `current_frame / total_frames_in_current_clip` format.

### Custom Frame Overlays

The template provides custom overlay options that can be added to individual frames:

- `rightlogos`: Adds ministry and IKS logos to the bottom right corner
- `instructorvideotop`: Adds a placeholder box for instructor video at the top right
- `instructorvideobottom`: Adds a placeholder box for instructor video at the bottom right
- `nofooter`: Hides the standard footer (title/author/frame count), keeps copyright notice, and excludes the frame from clip counts

Usage example:
```latex
\begin{frame}[instructorvideotop]
    \frametitle{My Slide Title}
    Slide content here
\end{frame}
```

You can combine multiple overlays:
```latex
\begin{frame}[rightlogos,instructorvideotop]
    \frametitle{My Slide Title}
    Slide content here
\end{frame}
```

## Advanced

It is safe to skip this section. Changing these files may potentially break the template. So edit them at own risk!

- `preamble/packages.tex`: central package list. XeLaTeX is assumed, so `fontspec` and friends are already loaded here.
- `preamble/languages.tex`: font helpers for transliteration and Indic scripts. Drop font files under `fonts/` and the helper macros will auto-detect them.
- `preamble/macros.tex`: Beamer theme, colours, overlays, and course-specific macros.

### Fonts

Bundled `.ttf/.otf` files in `fonts/` are preferred for reproducible builds. The helper macros in `preamble/languages.tex` first try to load the local file you name (e.g. `NotoSerifDevanagari-Regular.ttf`) and fall back to the system-wide family only if the file is absent. Supply both regular and bold faces when possible so `fontspec` does not have to fake bold weights.

When introducing a new script, copy the relevant Noto (or other) fonts into `fonts/` and add an `\IKSDefineFontFamily` (or `\IKSDefineFontFamilyWithBold`) declaration that points to the file names plus the font name reported by `fc-list`/Font Book.

## Suggested Workflow

1. Update metadata in `details.tex`.
2. Author or copy slides under `modules/`.
3. Add `\startclip` wherever you may want to insert a break in slide-deck to start new recording. This will insert a new title page with auto-incremented clip number.
4. Use frame overlay options (`rightlogos`, `instructorvideotop`, `instructorvideobottom`, `nofooter`) as needed for individual frames.
5. Run `make` and check `slides.pdf`.

This keeps the main `slides.tex` thin while allowing reuse across modules and delivery formats.
