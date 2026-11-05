# Konfiguracja latexmk: `latexmk` (lub `make`) w katalogu master/ buduje build/main.pdf
$pdf_mode = 4;                 # lualatex (potrzebny pakietowi luavlna: sierotki bez ręcznych tyld)
$bibtex_use = 2;               # biber uruchamiany automatycznie, gdy trzeba
$out_dir = 'build';
@default_files = ('main.tex');
$lualatex = 'lualatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';
