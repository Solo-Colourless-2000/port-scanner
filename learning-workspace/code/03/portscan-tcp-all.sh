#!/bin/sh

set -eu

# Display the command's usage information.
usage() {
    echo "Usage: \
${0##*/} \
-T<0-5> \
<target-hosts.txt> \
<exclude-hosts.txt>"
}

# Reject the command when no arguments are provided.
if [ "$#" -eq 0 ]; then
  echo "Error: Target hosts must be specified"
  usage
  exit 1
fi

# Show usage information when the -h option is specified.
if [ "$1" = "-h" ]; then
  usage
  exit 0
fi

# Get today's date for the results directory name.
today="$(date +%Y%m%d)"

# Create the results directory if it does not exist.
if [ ! -d "./results/${today}" ]; then
  mkdir -p "./results/${today}"
fi

# Get the timestamp for result file names.
now="$(date +%Y%m%d_%H%M%S)"

if [ "$#" -lt 2 ] || [ "$#" -gt 3 ]; then
  echo "Error: Specify two or three arguments"
  usage
  exit 1
fi

timing_template="$1"

