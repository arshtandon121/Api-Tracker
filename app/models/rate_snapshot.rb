class RateSnapshot < ApplicationRecord
  has_many :courier_rates, dependent: :destroy
end
