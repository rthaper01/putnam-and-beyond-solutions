# latexmkrc for automatic Asymptote diagram compilation

# Enable Asymptote processing for .asy files
add_cus_dep('asy', 'pdf', 0, 'asy2pdf');

sub asy2pdf {return system("asy -f pdf '$_[0]'");}

# Ensure latexmk knows to process .asy files
$clean_ext .= ' asy.log asy.dep';

# Automatically rerun asy if .asy files change
push @generated_exts, 'pdf';

# Optional: If you want to use -shell-escape for automatic asy calls in LaTeX
$pdflatex = 'pdflatex -shell-escape %O %S';
