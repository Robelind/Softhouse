class InDataParser
  def parse(data)
    persons = Array.new

    data = data.drop_while{|line| line.strip.length==0 || line.strip[0] != 'P'} # Find first person
    while data.any?
      # Extract the lines belonging to the person, i.e. up until next person (if any)
      person_data = [data.first].chain(data.drop(1).take_while{|line| line.length > 0 && line.strip[0] != 'P'}).to_a

      person = parse_person(person_data)
      if person != nil
        persons.push(person)
      end

      # Find next person
      data = data.drop(person_data.size).drop_while{|line| line.strip.length==0 || line.strip[0] != 'P'}
    end
    persons
  end

  private
  def parse_person(data)
    data_parts = data[0].split("|")
    person = nil

    if data_parts.length >= 3
      family_member = nil

      person = Person.new(data_parts[1], data_parts[2])

      # Process each line and extract the data
      data.drop(1).each do |line|
        data_parts = line.split("|").map{|dp| dp.strip}
        if data_parts.length >= 3
          case data_parts[0]
            when 'A'
              if family_member != nil
                family_member.address = Address.new(data_parts[1], data_parts[2], data_parts[3])
              else
                person.address = Address.new(data_parts[1], data_parts[2], data_parts[3])
              end
              when 'T'
                if family_member != nil
                  family_member.phone_info = PhoneInfo.new(data_parts[1], data_parts[2])
                else
                  person.phone_info = PhoneInfo.new(data_parts[1], data_parts[2])
                end
              when 'F'
                family_member = FamilyMember.new(data_parts[1], data_parts[2])
                person.family_members.push(family_member)
              else
                puts "\"#{data_parts[0]}\" is invalid"
          end
        else
          puts "\"#{line}\" is invalid"
        end
      end
    else
      puts "\"#{data[0]}\" is invalid"
    end

    person
  end
end
