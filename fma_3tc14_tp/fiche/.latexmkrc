# Build the fiche's portrait edition alongside the normal PDF.
$pdflatex = 'pdflatex %O %S && sh ./fiche-2up.sh %S';
