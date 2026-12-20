require 'nmap/xml'
require 'optparse'

# Set the default output file name.
output_file = "portscan-result.csv"

# Register command-line options.
opt = OptionParser.new

# Override the output file name when specified.
opt.on('-o', '--output FILE', 'Output file name') do |value|
  output_file = value
end

# Show usage information and exit.
opt.on('-h', '--help', 'Show help') do
  puts opt
  exit 0
end

# Parse options and validate the input file argument.
opt.parse!(ARGV)

if ARGV.length != 1
  abort 'Error: Specify exactly one XML input file.'
end

nmap_file = ARGV[0]

# Display the XML file to be parsed.
puts "[+] parse xml file:
#{nmap_file}
-----------------------------------------------------"
