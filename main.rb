require_relative 'in_data'
require_relative 'models'
require_relative 'in_data_parser.rb'
require_relative 'xml_generator'

InData.each do |line|
  puts line
end
puts ""

persons = InDataParser.new.parse(InData)
xml = XmlGenerator.new.generate(persons)

puts ""
xml.write($stdout, 2)
