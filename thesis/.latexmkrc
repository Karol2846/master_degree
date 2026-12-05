$pdf_mode = 4;
$bibtex_use = 2;
$out_dir = 'build';
@default_files = ('main.tex');
$lualatex = 'lualatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';
