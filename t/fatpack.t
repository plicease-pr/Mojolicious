use strict;
use warnings;
use Test::More;
use Mojo::Loader qw( data_section );
use Mojo::File;
use File::Temp ();

my $perl = Mojo::File->new($^X)->realpath->to_string;
note "perl = $perl";

my $dir = Mojo::File->new(File::Temp->newdir);
chdir $dir;


# this patch needs to work with 5.20
$dir->child('foo.pl')->spurt(data_section('main', 'foo.pl'));

my $out = `$perl -c foo.pl 2>&1`;
if(is $?, 0) {
    note $out;
} else {
    diag $out;
}

$out = `fatpack pack foo.pl > foo.packed.pl`;
if(is $?, 0) {
    note $out;
} else {
    diag $out;
}

$out = `$perl -c foo.packed.pl 2>&1`;
if(is $?, 0) {
    note $out;
} else {
    diag $out;
}

chdir '/';

done_testing;

__DATA__

@@ foo.pl
use strict;
use warnings;
use Mojo::UserAgent;

exit 0;
