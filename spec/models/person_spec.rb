require 'rails_helper'

RSpec.describe Person, type: :model do
  it "invalid without a name" do 
    person = Person.new(name: nil)
    expect(person).not_to be_valid
  end

  it "valid if this has all attributes" do 
    person = Person.new(name:"abc",phone:7879134343,address:"xyz indore")
    expect(person).to be_valid
  end

  it "it is invalid if phone number is missing" do 
    person = Person.new(name:"abc",address:"xyz indore")
    expect(person).not_to be_valid
  end
end
