#! /bin/bash

SCRIPT_DIR="$(dirname $(realpath $0))"

pandoc "$SCRIPT_DIR/"*.md -o Cloud_Practitioner.pdf
