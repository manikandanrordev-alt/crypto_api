class Price < ApplicationRecord
  validates :symbol, presence: true, uniqueness: true
  validates :value, presence: true
end