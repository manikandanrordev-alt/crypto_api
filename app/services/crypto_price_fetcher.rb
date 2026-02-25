require "net/http"
require "json"

class CryptoPriceFetcher
  API_URL = "https://api.coingecko.com/api/v3/simple/price"
  API_KEY = "CG-u5ZvsvVpyous4vka8YZcQcAr"

  def self.fetch(symbol)
    uri = URI("#{API_URL}?ids=#{symbol}&vs_currencies=usd")

    request = Net::HTTP::Get.new(uri)
    request["x-cg-demo-api-key"] = API_KEY

    response = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
      http.request(request)
    end

    return nil unless response.is_a?(Net::HTTPSuccess)

    data = JSON.parse(response.body)
    data.dig(symbol, "usd")
  rescue StandardError => e
    Rails.logger.error("CoinGecko API failed: #{e.message}")
    nil
  end
end