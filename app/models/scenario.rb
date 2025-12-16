class Scenario < ApplicationRecord
  belongs_to :origin_address, class_name: "Address"
  belongs_to :destination_address, class_name: "Address"
end
