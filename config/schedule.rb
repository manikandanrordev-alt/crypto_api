set :environment, "development"
set :output, "log/cron.log"
every 1.minute do
  runner "FetchCryptoPriceJob.perform_later('bitcoin')"
end