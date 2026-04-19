#!/bin/sh


set -e

. ./impl/opts.sh
. ./impl/common-util.sh
. ./impl/linux-util.sh


check-preconditions

debloat-linux

