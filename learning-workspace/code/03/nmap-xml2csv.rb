require 'nmap/xml'
require 'optparse'
require 'csv'
require 'nokogiri'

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

# Validate the input file.
if !File.file?(nmap_file)
  abort "Error: Input is not a regular file."
end

if File.zero?(nmap_file)
  abort "Error: Input file is empty."
end


# Check that the XML is well-formed.
begin
  input_file = File.read(nmap_file)
  Nokogiri::XML(input_file) do |config|
    config.strict.nonet
  end
rescue Nokogiri::XML::SyntaxError => e
  abort "Error: #{e.message}"
rescue SystemCallError => e
  abort "Error: #{e.message}"
end


# Display the XML file to be parsed.
puts "[+] parse xml file:
#{nmap_file}
-----------------------------------------------------"

# Collect host and port information from the XML file.
rows = []

Nmap::XML.open(nmap_file) do |xml|
  xml.each_host do |host|
    if host.status.to_s == "up"
      ports = []

      host.each_port do |port|
        
        if port.state.to_s == "open"
          number = port.number
          service = port.service
          
          ports << "#{number}(#{service})"
        end
      end

      if !ports.empty?
        row1 = host.ip.to_s
        row2 = ports.join(", ")
        rows << [row1, row2]
      end
    end
  end
end

# Display the collected rows for verification.
p rows

# Write the collected rows to the CSV file.
CSV.open(output_file, "w") do |csv|
  rows.each do |row|
    csv << row
  end
end

# Display the output file path.
puts "-----------------------------------------------------
[+] Output: #{output_file}"
