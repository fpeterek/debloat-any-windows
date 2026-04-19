#!/bin/sh


set -e

. ./impl/opts.sh
. ./impl/common-util.sh
. ./impl/windows-util.sh
. ./impl/linux-util.sh


run-debloat() {
    debloat-win
    debloat-linux
}


check-preconditions

run-debloat

