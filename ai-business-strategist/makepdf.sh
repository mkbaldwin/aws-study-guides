#! /bin/bash

SCRIPT_DIR="$(dirname $(realpath $0))"

#pandoc "$SCRIPT_DIR/"*.md -o ai-business-strategist.pdf

echo "claude.md"
pandoc "$SCRIPT_DIR/"01-front-matter.md "$SCRIPT_DIR/"claude.md -o claude.pdf

echo "notes.md"
pandoc "$SCRIPT_DIR/"01-front-matter.md "$SCRIPT_DIR/"notes.md -o my-notes.pdf

echo "trap-check-answer.md"
pandoc "$SCRIPT_DIR/"01-front-matter.md "$SCRIPT_DIR/"trap-check-answer.md -o common-traps.pdf
