#!perl -T
use strict;

BEGIN {
    unshift @INC, 't/lib';
}

use Test::More;

if ( !$ENV{AUTHOR_TESTING} ) {
    plan skip_all => "Skipping author tests. Set AUTHOR_TESTING=1 to run them.";
}
if ( !eval "use Test::Pod 1.14; 1" ) {
    plan skip_all => "Test::Pod 1.14 is required for testing POD";
}

all_pod_files_ok();
