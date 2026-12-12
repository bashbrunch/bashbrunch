#!/bin/bash

model=$2
prompt=$3

response=$(gemini \
  --model "$model" \
  --approval-mode plan \
  --output-format text \
  -p "$prompt"
)

printf '%s\n' "$response"
printf '\n'

