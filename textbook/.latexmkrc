# Settings for latexmk, read automatically when it runs in this folder.
#   latexmk             draft, with the placeholders:   build/main.pdf
#   latexmk final.tex   final version, no placeholder:  build/final.pdf,
#                       then copied to textbook.pdf, the version to commit
#   latexmk commands.tex  the commands, with examples: build/commands.pdf,
#                       then copied to design.pdf

@default_files = ('main.tex');
$pdf_mode = 4;           # LuaLaTeX
$out_dir  = 'build';
$lualatex = 'lualatex -interaction=nonstopmode -halt-on-error -file-line-error -synctex=1 %O %S';

# After a successful build, except of the draft: update the committed copy.
use File::Copy;
# The names must differ: when a build fails, LuaLaTeX deletes a PDF of this
# folder that has the same name as the source.
my %published = (final => 'textbook.pdf', commands => 'design.pdf');
$success_cmd = 'internal publish %R %D';
sub publish {
    my ($root, $pdf) = @_;
    my $copy = $published{$root} or return 0;
    copy($pdf, $copy) or do {
        warn "$copy was NOT updated (is it open in a PDF reader?): $!\n";
        return 1;
    };
    print "$copy updated from $pdf\n";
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
