class EasyshipService
  URL = "https://public-api.easyship.com/2024-09/rates"

  def initialize(token)
    @token = token
  end

  def get_rates(payload)
    conn = Faraday.new(url: URL)
    response = conn.post do |req|
      req.headers['Content-Type'] = 'application/json'
      req.headers['Authorization'] = "Bearer #{@token}"
      req.headers['Accept'] = 'application/json'
      req.body = payload
    end
    
    if response.success?
      JSON.parse(response.body)
    else
      { error: "API Request Failed: #{response.status} - #{response.body}" }
    end
  end
end
