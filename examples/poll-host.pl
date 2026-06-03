#!/usr/bin/perl

# perl examples/poll-host.pl HOSTNAME
#
# poll single host specified on the command-line and print all port names

use strict;
use lib 'lib';
use experimental 'signatures';
use feature 'say';
use SPAM::Host;
use SPAM::Misc;

# create a host instance with hostname
my $h = SPAM::Host->new(
  name => $ARGV[0],
  roles => [ 'switch' ],
  mesg => sub ($s, @arg) {
    tty_message("$s\n", @arg);
  }
);

# poll host
$h->poll;
my @ports = $h->snmp->ports;

# print ports
say join("\n", @ports);
say '---------------------';
say scalar(@ports), ' ports';
