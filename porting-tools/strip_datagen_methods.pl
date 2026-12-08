#!/usr/bin/perl
# Removes whole methods whose signature mentions datagen-only types (DataGenContext, Registrate*Provider, ...),
# counting braces (string/char literals and comments skipped). Usage: strip_datagen_methods.pl <files...>
use strict; use warnings;
my $sig = qr/DataGenContext|RegistrateRecipeProvider|RegistrateBlockstateProvider|RegistrateItemModelProvider|RegistrateBlockLootTables|RecipeOutput|RecipeBuilder/;
for my $file (@ARGV) {
    open my $in, '<:raw', $file or die; local $/; my $s = <$in>; close $in;
    my $n = 0;
    while ($s =~ /^([ \t]*(?:\@\w+\s+)*(?:(?:public|private|protected|static|final)\s+)+(?:<[^>]*(?:<[^>]*>[^>]*)*>\s+)?[\w<>\[\], ?.]+?\s+\w+\s*\((?:[^()]|\([^()]*\))*\)\s*(?:throws [\w, ]+)?\s*)\{/mg) {
        my $head = $1; my $start = $-[0]; my $i = $+[0];
        next unless $head =~ $sig; my $depth = 1; my $len = length $s;
        while ($i < $len && $depth > 0) {
            my $c = substr($s,$i,1);
            if ($c eq '"') { $i++; while ($i<$len) { my $d=substr($s,$i,1); if ($d eq chr(92)) {$i+=2;next} $i++; last if $d eq '"'; } next; }
            if ($c eq "'") { $i++; while ($i<$len) { my $d=substr($s,$i,1); if ($d eq chr(92)) {$i+=2;next} $i++; last if $d eq "'"; } next; }
            if ($c eq '/' && substr($s,$i,2) eq '//') { my $e=index($s,"\n",$i); $i = $e<0?$len:$e; next; }
            $depth++ if $c eq '{'; $depth-- if $c eq '}';
            $i++;
        }
        # also swallow trailing newline
        $i++ if substr($s,$i,1) eq "\n";
        substr($s,$start,$i-$start) = '';
        pos($s) = $start; $n++;
    }
    if ($n) { open my $o,'>:raw',$file or die; print $o $s; close $o; print "$file: $n methods\n"; }
}
