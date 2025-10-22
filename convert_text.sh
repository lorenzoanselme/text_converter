#!/bin/bash

INPUT_FILE="$1"
OPTION="$2"

BASENAME="${INPUT_FILE%.*}
EXT="${INPUT_FILE##*.}

case "$OPTION" in
    --upper)
        OUTPUT_FILE="${BASENAME}_upper.${EXT}"
        tr '[:lower:]' '[:upper:]' < "$INPUT_FILE" > "$OUTPUT_FILE"
        ;;
    --lower)
        OUTPUT_FILE="${BASENAME}_lower.${EXT}"
        tr '[:upper:]' '[:lower:]' < "$INPUT_FILE" > "$OUTPUT_FILE"
        ;;
    --reverse)
        OUTPUT_FILE="${BASENAME}_reverse.${EXT}"
        tac < "$INPUT_FILE" > "$OUTPUT_FILE"
        ;;
esac