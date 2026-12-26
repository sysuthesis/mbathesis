#!/bin/sh
set -eu
cd "$(dirname "$0")"
mkdir -p build/body
latexmk -xelatex -synctex=1 -outdir=build -interaction=nonstopmode -halt-on-error -file-line-error sysuthesis.tex
