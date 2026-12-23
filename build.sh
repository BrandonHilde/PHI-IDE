#!/bin/sh
# Builds PHI-IDE on a Mac or Linux (see build.phi): ./build.sh [run|app|test]
cd "$(dirname "$0")" || exit 1
case "$(uname -s)" in
	Darwin) target=macos ;;
	*) target=linux64 ;;
esac
exec "${PHI_EXE:-phi}" run build.phi --target $target -- "$@"
