# Helper to clean up formatting
def clean_address(attrs)
  attrs.delete_if { |k, v| v.nil? || v.empty? }
end

Address.create!([
  {
    nickname: "Casper Warehouse (Origin)",
    line_1: "1561 Arbor Court",
    state: "Wyoming",
    city: "Casper",
    postal_code: "82601",
    country_alpha2: "US",
    company_name: "easyship31676",
    contact_name: "Easyship Admin",
    contact_phone: "8763836826"
  },
  {
    nickname: "Brooklyn Home (Destination)",
    line_1: "55 PROSPECT ST UNIT 401",
    state: "NY",
    city: "BROOKLYN",
    postal_code: "11201",
    country_alpha2: "US",
    contact_name: "arsh",
    contact_phone: "9798367937"
  },
  {
    nickname: "Toronto Office",
    line_1: "100 Queen St W",
    state: "ON",
    city: "Toronto",
    postal_code: "M5H 2N2",
    country_alpha2: "CA",
    contact_name: "John Doe",
    contact_phone: "4165550199"
  },
  {
    nickname: "London Branch",
    line_1: "10 Downing Street",
    city: "London",
    postal_code: "SW1A 2AA",
    country_alpha2: "GB",
    contact_name: "Jane Smith",
    contact_phone: "02079250918"
  }
])

puts "Seeded #{Address.count} addresses."
