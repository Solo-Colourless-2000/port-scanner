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
if[ "$#" -eq 0]; then
  echo "Error: Target hosts must be specified"
  usage
  exit 1
fi

if[$1 = "-h"]; then
  usage
  exit 0
fi
