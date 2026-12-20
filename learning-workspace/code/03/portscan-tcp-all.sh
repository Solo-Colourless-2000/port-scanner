#!/bin/sh

set -eu

# Display the command's usage information.
usage() {
    echo "Usage: portscan-tcp-all.sh -T<0-5> <target-hosts.txt> [<exclude-hosts.txt>]"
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

# Validate the number of arguments.
if [ "$#" -lt 2 ] || [ "$#" -gt 3 ]; then
  echo "Error: Specify two or three arguments"
  usage
  exit 1
fi

# Validate the timing template.
timing_template="$1"

case "$timing_template" in
  -T[0-5])
    :
    ;;
  *)
    echo "Error: Invalid timing template"
    usage
    exit 1
    ;;
esac

# Read and display the target hosts.
hosts="$(cat "$2")"
echo "Target: ${hosts}"

# Read the optional list of excluded hosts.
if [ "$#" -eq 3 ]; then
  exclude_hosts="$(cat "$3")"
  echo "Exclude Hosts: ${exclude_hosts}"
  
  exclude_option="--exclude ${exclude_hosts}"
else
  exclude_hosts=""
  exclude_option=""
fi

# Get today's date for the results directory name.
today="$(date +%Y%m%d)"

# Create the results directory if it does not exist.
if [ ! -d "./results/${today}" ]; then
  mkdir -p "./results/${today}"
fi

# Get the timestamp for result file names.
now="$(date +%Y%m%d_%H%M%S)"

