#!/usr/bin/env bash

# define browser command
BROWSER="firefox --kiosk"

# get default route, save it as variable
DEFAULT_ROUTE=$(ip route | grep default | awk '{print $3}')

# modify DEFAULT_ROUTE to add http:// in front of and end route with
START_URL="http://$(echo $DEFAULT_ROUTE | sed 's/\.[0-9]*$/.77/')/index.php"

echo "Starting browser with URL: $START_URL"

$BROWSER $START_URL
