FROM ubuntu:22.04

# Install BIND and its configuration validation utilities.
RUN apt-get update && \
apt-get install bind9 bind9-utils && \
rm -f /etc/bind/rndc.key