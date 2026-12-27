# This template uses xeCJK. Keep main.tex and this file at the project root.
@default_files = ('main.tex');
$pdf_mode = 5;
# Some online editors pass -pdf explicitly, overriding the default mode.
$pdflatex = 'xelatex %O %S';
