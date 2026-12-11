# latexmk configuration: run `latexmk` in this folder.
$pdf_mode = 1;                  # pdflatex
$bibtex_use = 2;                # run bibtex when needed
$out_dir = 'build';             # keep auxiliary files out of the source tree
@default_files = ('main.tex');
$pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';

# \include{chapters/...} writes chapters/*.aux inside the output folder,
# so those sub-folders must exist before pdflatex runs.
use File::Path qw(make_path);
make_path("$out_dir/chapters", "$out_dir/backmatter");
