require "rexml/document"
include REXML

class XmlGenerator
  def generate(persons)
    doc = Document.new
    people = doc.add_element('people')
    persons.each do |person|
      people.add_element(add_person(person))
    end
    doc
  end

  private
  def add_person(person)
    element = Element.new('person')

    element.add_element('firstname').add_text(person.first_name)
    element.add_element('lastname').add_text(person.last_name)
    add_address(element, person.address)
    add_phone(element, person.phone_info)
    person.family_members.each do |family_member|
      member = element.add_element('family')
      member.add_element('name').add_text(family_member.name)
      member.add_element('born').add_text(family_member.born)
      add_address(member, family_member.address)
      add_phone(member, family_member.phone_info)
    end
    element
  end

  private
  def add_address(parent, address)
    if address != nil
      element = parent.add_element('address')
      element.add_element('street').add_text(address.street)
      element.add_element('city').add_text(address.city)
      element.add_element('zip').add_text(address.zip)
    end
  end

  private
  def add_phone(parent, phone_info)
    if phone_info != nil
      element = parent.add_element('phone')
      element.add_element('mobile').add_text(phone_info.mobile)
      element.add_element('landline').add_text(phone_info.land_line)
    end
  end
end
