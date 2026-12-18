#!/bin/bash

[[ "$__debug" -eq 1 ]] && set -x

# main retropie install location
rootdir="/opt/retropie"

user="pi"

home="/home/pi"
datadir="$home/RetroPie"
biosdir="$datadir/BIOS"
romdir="$datadir/roms"
emudir="$rootdir/emulators"
configdir="$rootdir/configs"

scriptdir="$home/RetroPie-Setup"
scriptdir="$(cd "$scriptdir" && pwd)"

__logdir="$scriptdir/logs"
__tmpdir="$scriptdir/tmp"
__builddir="$__tmpdir/build"
__swapdir="$__tmpdir"

source "$scriptdir/scriptmodules/system.sh"
source "$scriptdir/scriptmodules/helpers.sh"
source "$scriptdir/scriptmodules/inifuncs.sh"
source "$scriptdir/scriptmodules/packages.sh"

setup_env

rp_registerAllModules

#ensureFBMode 320 240

#setupDirectories

joy2keyStart

ROM="$1"

case "${ROM##*.}" in
    sh|SH)
        bash "$ROM"
        ;;
    py|PY)
        python3 "$ROM"
        ;;
    cpp|CPP)
        "$ROM"
        ;;
    *)
        echo "Unsupported file: $ROM"
        sleep 3
        ;;
esac

joy2keyStop

