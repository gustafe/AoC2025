#! /usr/bin/env perl
# Advent of Code 2025 Day 12 - Christmas Tree Farm - complete solution
# https://adventofcode.com/2025/day/12
# https://gerikson.com/files/AoC2025/UNLICENSE
###########################################################

use Modern::Perl '2015';
# useful modules
use List::Util qw/sum/;
use Data::Dump qw/dump/;
use Test::More;
use Time::HiRes qw/gettimeofday tv_interval/;
sub sec_to_hms;

my $start_time = [gettimeofday];
#### INIT - load input data from file into array

my $testing = 0;
my @input;
my $file = $testing ? 'test.txt' : 'input.txt';

open( my $fh, '<', "$file" );
while (<$fh>) { chomp; s/\r//gm; push @input, $_; }

### CODE
my $shapes;
my $areas;
for ( my $idx = 0; $idx <= $#input; $idx++ ) {
    if ( $input[$idx] =~ /^(\d)\:$/ ) {
        my $shape_id = $1;
        for my $j ( 1 .. 3 ) {
            push @{ $shapes->{$shape_id} },
                [ split( //, $input[ $idx + $j ] ) ];
        }
    }
    if ( $input[$idx] =~ /^(\d+)x(\d+): (.*)$/ ) {
        push @{$areas}, { h => $1, w => $2, reqs => [ split( /\s+/, $3 ) ] };
    }
}
dump $shapes if $testing;
dump $areas  if $testing;

my $ok = 0;
for my $A (@$areas) {
    my $gross_area = 9 * sum( @{ $A->{reqs} } );
    say "Tiles: $gross_area";
    my $target_area = ( $A->{h} * $A->{w} );
    say "Area: $target_area";
    if ( $target_area >= $gross_area ) {
        $ok++;
    }
}
say $ok;
### FINALIZE - tests and run time
is( $ok, 497, "Answer: $ok" );
done_testing();
say sec_to_hms( tv_interval($start_time) );

### SUBS
sub sec_to_hms {
    my ($s) = @_;
    return sprintf("Duration: %02dh%02dm%02ds (%.3f ms)",
    int( $s/(3600) ), ($s/60) % 60, $s % 60, $s * 1000 );
}

###########################################################

=pod

=head3 Day 12: Christmas Tree Farm

=encoding utf8

I<Published 2026-12-02>.

Score: 1

=cut
