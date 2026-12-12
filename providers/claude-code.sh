#!/bin/bash

model=$2
prompt=$3

response=$(claude -p \
  --model "$model" \
  --tools "" \
  --output-format text \
  "$prompt"
)

printf '%s\n' "$response"
printf '\n'

