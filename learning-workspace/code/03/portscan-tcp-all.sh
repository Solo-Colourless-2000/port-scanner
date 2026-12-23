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

# Process each target host or network.
while IFS= read -r h; do
  # Skip empty lines.
  if [ -z "$h" ]; then
    continue
  fi
  
  # Replace slashes with underscores for result file names.
  host_name="$(printf '%s' "$h" | tr '/' '_')"
  printf '%s\n' "$host_name"

  # Construct the XML and text output paths.
  xml_file="./results/${today}/${host_name}_syn_ping_${now}.xml"
  txt_file="./results/${today}/${host_name}_syn_ping_${now}.txt"

  # Display the planned Nmap command without executing it.
  printf '%s\n' "Planned command: sudo nmap ${timing_template} ${exclude_option} -v -n -p- -PS22,80,443 -sS --host-timeout 30m -oX ${xml_file} -oN ${txt_file} $h"

  # Initialize the positional parameters.
  set -- "$timing_template"

  # Check whether excluded hosts are specified.
  if [ -n "$exclude_hosts" ]; then
    set -- "$@" "$exclude_hosts"
  fi
  
  # Display the argument count and each argument.
  printf 'Argument count: %s\n' "$#"
  printf '%s\n' "$@"


done <<EOF
$hosts
EOF

