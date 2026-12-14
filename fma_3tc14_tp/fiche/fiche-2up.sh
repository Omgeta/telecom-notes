#!/bin/sh
set -eu

case "${1##*/}" in
    fiche.tex) ;;
    *) exit 0 ;;
esac

build_dir=$(mktemp -d ./.fiche-2up.XXXXXX)
trap 'rm -rf -- "$build_dir"' EXIT
trap 'exit 1' HUP INT TERM

if ! pdflatex -halt-on-error -interaction=nonstopmode \
    -output-directory="$build_dir" -jobname=fiche-compact \
    fiche.tex > "$build_dir/compile.log"; then
    cat "$build_dir/compile.log" >&2
    exit 1
fi

if ! pdfjam "$build_dir/fiche-compact.pdf" --nup 1x2 --paper a4paper \
    --outfile "$build_dir/fiche-2up.pdf" > "$build_dir/pdfjam.log" 2>&1; then
    cat "$build_dir/pdfjam.log" >&2
    exit 1
fi

mv -f -- "$build_dir/fiche-2up.pdf" fiche-2up.pdf
