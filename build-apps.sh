#!/bin/bash
# The apps and games built with maxsdk. Output goes to build/apps/ and build/games/.
# llvm_bench is not built here: it compares against ps2dev's gcc (see its README).
set -e
cd "$(dirname "$0")"
for app in apps/model apps/procgen games/quake1 games/quake2 games/quake3 games/descent3 games/hexen2 \
           games/halflife games/duke3d games/doom apps/njemu; do
  echo "=== $app"
  # its source lists look at the submodules
  case $app in */halflife|*/duke3d|*/njemu) make -C $app submodules ;; esac
  make -C $app
done
echo "=== pcsx"
git -C apps/pcsx submodule update --init deps/libchdr deps/libretro-common
make -C apps/pcsx -f Makefile.maxsdk
