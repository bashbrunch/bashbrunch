#!/bin/bash

brunch_root="."
session_id="$(date +%s)-$RANDOM-$RANDOM"

if [ -n "$BRUNCH_ROOT" ]; then
  brunch_root="$BRUNCH_ROOT"
fi

source "$brunch_root/src/init.sh"

register_cleanup stop_logs_trail
register_cleanup cleanup_session

export_variables
export_functions

source_extensions

println "BashBrunch $version"
println "Use /? for help"
println ""

println "Session ID: $session_id"
println "Active Provider: $provider"
println "Active Model: $model"
println ""

extensions_load

if [ $proxying -ne 0 ]; then
  println "Running in proxy mode."
  println ""
fi

if [ $broadcasting -ne 0 ]; then
  println "Running in broadcast mode."
  println "Be alert, the assistant is interrupted by your input."
  println ""

  start_logs_trail
fi

while [ true ]; do
  if [ "$requested_exit" -ne 0 ]; then
    break
  fi

  active=$(get_controller)
  extensions_pre_loop

  if [ $proxying -ne 0 ]; then
    proxy_loop
  elif [ $broadcasting -ne 0 ]; then
    broadcast_loop
  elif [ "$active" = "user" ]; then
    use_color_user
    user_loop
  elif [ "$active" = "ai" ]; then
    use_color_ai
    ai_loop
  fi

  extensions_post_loop
done

if [ $requested_exit -eq 2 ]; then
  println "Exiting! (session closed by AI)"
else
  println "Exiting!"
fi

