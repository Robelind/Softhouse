# frozen_string_literal: true

class Person
  attr_accessor :first_name, :last_name, :address, :phone_info, :family_members

  def initialize(first_name, last_name)
    @first_name = first_name
    @last_name = last_name
    @family_members = []
  end
end

class FamilyMember
  attr_accessor :name, :born, :address, :phone_info

  def initialize(name, born)
    @name = name
    @born = born
  end
end

class PhoneInfo
  attr_accessor :mobile, :land_line

  def initialize(mobile, land_line)
    @mobile = mobile
    @land_line = land_line
  end
end

class Address
  attr_accessor :street, :city, :zip

  def initialize(street, city, zip)
    @street = street
    @city = city
    @zip = zip
  end
end
