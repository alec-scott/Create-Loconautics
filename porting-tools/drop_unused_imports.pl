#!/usr/bin/perl
# Drops single-type imports whose simple name never appears in the file body. Usage: drop_unused_imports.pl <files...>
use strict; use warnings;
for my $f (@ARGV) {
    open my $in,'<:raw',$f or die; local $/; my $s=<$in>; close $in;
    my @lines = split /(?<=\n)/, $s; my $body = join '', grep { !/^import / } @lines;
    my $n=0; my @out;
    for my $l (@lines) {
        if ($l =~ /^import (?!static)[\w.]+\.(\w+);/) { my $name=$1; if ($body !~ /\b\Q$name\E\b/) { $n++; next } }
        if ($l =~ /^import static [\w.]+\.(\w+|\*);/) { my $name=$1; if ($name ne '*' && $body !~ /\b\Q$name\E\b/) { $n++; next } }
        push @out,$l;
    }
    if ($n) { open my $o,'>:raw',$f or die; print $o @out; close $o; }
}
