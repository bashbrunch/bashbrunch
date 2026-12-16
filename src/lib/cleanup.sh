CLEANUP_FUNCTIONS=()

register_cleanup() {
  CLEANUP_FUNCTIONS+=("$1")
}

run_cleanup() {
  for fn in "${CLEANUP_FUNCTIONS[@]}"; do
    "$fn"
  done
}

trap run_cleanup EXIT

