#! /bin/bash

SCRIPT_DIR="$(dirname $(realpath $0))"

pandoc "$SCRIPT_DIR/"*.md -o Solutions_Architect.pdf
