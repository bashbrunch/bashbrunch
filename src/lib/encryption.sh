encrypt_data() {
  local data=$1
  local dek=$encrypt_key

  if [[ -z "$dek" ]]; then
    printf '%s' "$data"
    return 0
  fi

  local encrypted
  encrypted=$(printf '%s' "$data" | openssl enc \
    -aes-256-cbc -a -pbkdf2 -pass "pass:$dek") || return 1

  printf '%s' "$encrypted"
}

decrypt_data() {
  local data=$1
  local dek=$encrypt_key

  if [[ -z "$dek" ]]; then
    printf '%s' "$data"
    return 0
  fi

  local decrypted
  decrypted=$(printf '%s\n' "$data" | openssl enc \
    -aes-256-cbc -a -d -pbkdf2 -pass "pass:$dek")

  printf '%s' "$decrypted"
}

