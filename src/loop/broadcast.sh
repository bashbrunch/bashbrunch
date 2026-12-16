logs_trail_pid=0

broadcast_loop() {
  local prompt=$(request_user_input)
  remote_push "messages" "$prompt"
  history -s "$prompt"
}

logs_trail_loop() {
  while true; do
    local logs=$(fetch_remote_data "logs")
    println ""
    println ""
    println "$logs"
    println ""

    printf "continue> "
  done
}

start_logs_trail() {
  logs_trail_loop &
  logs_trail_pid=$!
}

stop_logs_trail() {
  if [ $logs_trail_pid -ne 0 ]; then
    kill $logs_trail_pid
    logs_trail_pid=0
  fi
}

