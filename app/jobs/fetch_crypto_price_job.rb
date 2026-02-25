class FetchCryptoPriceJob < ApplicationJob
  queue_as :default

  def perform(symbol)
    price_value = CryptoPriceFetcher.fetch(symbol)

    return unless price_value

    record = Price.find_or_initialize_by(symbol: symbol)
    record.update!(value: price_value, last_fetched_at: Time.current
    )
  end
end