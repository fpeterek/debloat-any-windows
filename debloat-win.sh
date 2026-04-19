#!/bin/sh


set -e

. ./impl/opts.sh
. ./impl/common-util.sh
. ./impl/windows-util.sh


check-preconditions

debloat-win

