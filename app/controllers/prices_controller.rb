class PricesController < ApplicationController
  def show
    price = Price.find_by(symbol: params[:symbol])

    if price
      render json: { symbol: price.symbol, price: price.value, last_fetched_at: price.last_fetched_at
      }
    else
      render json: { error: "Price not available yet" }, status: :not_found
    end
  end
end