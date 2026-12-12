#!/bin/bash

model=$2
prompt=$3

response=$(codex exec \
  --config 'approvals_reviewer="auto_review"' \
  --ephemeral \
  --model "$model" \
  --sandbox read-only \
  --skip-git-repo-check \
  "$prompt" \
  2>/dev/null
)

printf '%s\n' "$response"
printf '\n'

