#!/bin/bash

model=$2
prompt=$3

response=$(codex exec \
  -c model_reasoning_effort='"medium"' \
  --model "$model" \
  --sandbox read-only \
  --ask-for-approval never \
  --skip-git-repo-check \
  -o /dev/stdout \
  "$prompt"
)

printf '%s\n' "$response"
printf '\n'

