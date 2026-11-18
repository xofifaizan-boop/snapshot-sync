# snapshot-sync

Build, verify and serve chain snapshots so a replacement host is online in minutes
instead of syncing from genesis.

    ./build.sh /var/lib/flop flop-testnet
    ./serve.sh /srv/snapshots 8080

Checksums are written next to every archive and `verify.sh` refuses to publish an
archive whose height is behind the current finalized head.

## Pruning

    ./prune.sh /srv/snapshots 3

Three retained, newest wins.
