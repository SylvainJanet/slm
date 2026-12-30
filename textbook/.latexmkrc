# Settings for latexmk, read automatically when it runs in this folder.
#   latexmk             draft, with the placeholders:   build/main.pdf
#   latexmk final.tex   final version, no placeholder:  build/final.pdf,
#                       then copied to textbook.pdf, the version to commit

@default_files = ('main.tex');
$pdf_mode = 4;           # LuaLaTeX
$out_dir  = 'build';
$lualatex = 'lualatex -interaction=nonstopmode -halt-on-error -file-line-error -synctex=1 %O %S';

# After a successful build of the final version only: update textbook.pdf.
use File::Copy;
$success_cmd = 'internal publish_final %R %D';
sub publish_final {
    my ($root, $pdf) = @_;
    return 0 if $root ne 'final';
    copy($pdf, 'textbook.pdf') or do {
        warn "textbook.pdf was NOT updated (is it open in a PDF reader?): $!\n";
        return 1;
    };
    print "textbook.pdf updated from $pdf\n";
    return 0;
}

# Glossary: sort the terms again whenever their list changes.
use File::Basename;
add_cus_dep('glo', 'gls', 0, 'sort_glossary');
sub sort_glossary {
    my ($name, $path) = fileparse($_[0]);
    return system("makeglossaries -q -d \"$path\" \"$name\"");
}
push @generated_exts, 'glo', 'gls', 'glg', 'ist';
