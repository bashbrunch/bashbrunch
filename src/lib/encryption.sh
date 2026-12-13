encrypt_data() {
  local data=$1
  local dek=$encrypt_key

  local encrypted=$(printf '%s' "$data" | openssl \
    enc -aes-256-cbc \
    -a -pbkdf2 -pass \
    "pass:$dek"
  )

  printf '%s' "$encrypted"
}

decrypt_data() {
  local data=$1
  local decrypted=$(printf '%s' "$data" | openssl \
    enc -aes-256-cbc \
    -a -d -pbkdf2 -pass \
    "pass:$dek"
  )

  printf '%s' "$decrypted"
}

