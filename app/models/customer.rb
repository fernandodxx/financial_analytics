class Customer < ApplicationRecord
  has_many :transactions, dependent: :nullify

  enum :status, { active: 0, inactive: 1 }, default: :active

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
end
