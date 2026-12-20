require 'nmap/xml'
require 'optparse'

nmap_file = ARGV[0]

output_file = "portscan-result.csv"

opt = OptionParser.new

opt.on('-o', '--output FILE', 'Output file name') do |value|
  puts value
end