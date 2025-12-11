class Person < ApplicationRecord
	after_create :log_print
	validates :name, :phone, :address, presence: true

	private

  def log_print
    puts "The name is #{self.name}"
    puts "The phone number is #{self.phone}"
    puts "The address is #{self.address}"
  end
end
