class User < ApplicationRecord
  has_secure_password

  validates :email, presence: true, uniqueness: true
  # You can add other fields like role, name, etc.
end
