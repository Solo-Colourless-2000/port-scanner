# Port Scanner

A personal project for learning port scanning, networking, and penetration testing.

This project is based on the book and its official sample code listed below, rather than being developed entirely from scratch.

The original exercises are adapted where appropriate to improve code readability, maintainability, input validation, error handling, and security.

## References

- **Book:** [ポートスキャナ自作ではじめるペネトレーションテスト](https://www.oreilly.co.jp/books/9784814400423/) by 小竹 泰一 (O'Reilly Japan, 2023)
- **Official repository:** [oreilly-japan/pentest-starting-with-port-scanner](https://github.com/oreilly-japan/pentest-starting-with-port-scanner)

## Status

Work in progress.

### Chapter 1: Docker and Lab Environment

- Wrote a Docker Compose configuration for six services: BIND, Nginx, PostgreSQL, SSH, a Log4j test application, and a penetration testing container.
- Configured Docker networking, including static IP and MAC addresses, port mappings, and a custom subnet.
- Validated the Compose configuration using `docker compose config -q`.
- Wrote a Dockerfile based on Ubuntu 22.04 to set up a penetration testing environment.
- Configured system packages, networking tools, a Python 3.11 virtual environment, and a non-root user.
- Practiced Dockerfile instructions, Linux permissions, and package management.

The Dockerfile for the penetration testing container has been reviewed but has not yet been tested through a complete image build.

### Chapter 2: Python and Network Scanning

- Implemented basic TCP Connect and SYN port scanners using Python sockets and Scapy.
- Learned how TCP connections work, including the three-way handshake, TCP flags, and sequence and acknowledgment numbers.
- Built and sent custom SYN, ACK, and FIN/ACK packets.
- Captured and inspected ICMP packets, including Echo Requests and Echo Replies.
- Analyzed TCP traffic with tcpdump and investigated unexpected RST packets.
- Practiced handling timeouts, missing responses, and unexpected TCP flags.
- Tested the scanners against local services on `127.0.0.1`.

TCP packet transmission and response handling have been tested, but a graceful TCP connection shutdown has not yet been verified.

### Chapter 3: Nmap Automation and Result Processing

- Developed a POSIX shell script for preparing Nmap scan configurations.
- Implemented command-line argument handling, input validation, help messages, and error handling.
- Added support for reading target and exclusion lists from external text files.
- Implemented date-based result directories and timestamped output file names.
- Practiced shell functions, conditional statements, loops, command substitution, parameter expansion, quoting, and positional parameters.
- Implemented a preview mode that displays planned commands without executing them.
- Tested valid and invalid command-line arguments and verified their exit statuses.
- Developed a Ruby utility for converting existing Nmap XML results into CSV files.
- Used OptionParser to implement command-line options, help messages, and input validation.
- Practiced Ruby blocks, nested iteration, conditional statements, arrays, string interpolation, and file handling.
- Used the Ruby CSV library to generate properly formatted CSV files.
- Resolved Ruby dependency issues using RubyGems.
- Verified XML parsing, data filtering, CSV generation, custom output file names, and CSV read-back using synthetic test data.

The shell script's preparation and preview functionality has been tested. Automated Nmap execution has not yet been implemented.

The Ruby XML-to-CSV converter has been successfully tested using synthetic XML data. Testing with actual scan results and comprehensive error handling remains incomplete.

### Chapter 4: Network Service Configuration

#### Nginx

- Created a Dockerfile based on the official Nginx image.
- Created a static HTML page and configured the image to serve it.
- Learned how Docker build contexts affect file paths in Dockerfile instructions.
- Successfully built and launched a standalone Nginx container.
- Configured local port mappings for HTTP testing.
- Verified HTTP connectivity and confirmed that the server returned the expected HTML with a `200 OK` response.
- Examined HTTP response headers, including Content-Type, Content-Length, ETag, and Last-Modified.
- Inspected Nginx startup logs, master and worker processes, and HTTP access logs.
- Learned how Docker networking can affect the source IP addresses recorded in application logs.
- Practiced troubleshooting Docker daemon connectivity and permission issues.
- Successfully stopped the container after completing the tests.

The static Nginx service has been successfully built and tested. The configuration differs from the original exercise by using a standard static web server configuration.

#### PostgreSQL

Currently learning PostgreSQL and the fundamentals of relational databases.

The next stage focuses on creating database initialization scripts, defining tables, applying constraints, inserting sample records, and configuring a containerized PostgreSQL service.

Implementation and runtime testing have not yet been completed.

## Technologies and Tools

- Linux
- Docker and Docker Compose
- Python
- Scapy
- Python sockets
- POSIX shell scripting
- Ruby and RubyGems
- Nmap
- tcpdump
- Nginx
- HTTP
- XML and CSV

## Learning Objectives

- Develop a deeper understanding of TCP/IP and network communication.
- Understand how port scanners work at the packet level.
- Improve scripting and programming skills through practical implementation.
- Learn how network services operate within containerized environments.
- Develop skills in processing and interpreting network investigation data.
- Understand the relationship between system configuration, network behavior, and security.
- Gain practical experience in troubleshooting, debugging, and validating software behavior.

## Intended Use

This project is intended for educational purposes and authorized testing in controlled lab environments.
