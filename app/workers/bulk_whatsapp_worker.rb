class BulkWhatsappWorker
  include Sidekiq::Worker

  def perform(numbers, message)
    numbers.each do |num|
      WhatsappSender.send_message(num, message)
      sleep(0.1) # small throttle
    end
  end
end
