
# app/services/whatsapp_sender.rb
class WhatsappSender
  include HTTParty

  # Replace with your Windows IP
  BASE_IP = "192.168.1.21"
  base_uri "http://#{BASE_IP}:3001"

  def self.send_message(phone, message)
    post("/send",
      body: { number: phone, message: message }.to_json,
      headers: { "Content-Type" => "application/json" },
      timeout: 10
    )
  rescue Errno::ECONNREFUSED, Net::OpenTimeout => e
    Rails.logger.error("[WhatsappSender] send_message error: #{e.class} #{e.message}")
    nil
  end

  def self.send_bulk(phones, message)
    post("/send-bulk",
      body: { phones: phones, message: message }.to_json,
      headers: { "Content-Type" => "application/json" },
      timeout: 30
    )
  rescue Errno::ECONNREFUSED, Net::OpenTimeout => e
    Rails.logger.error("[WhatsappSender] send_bulk error: #{e.class} #{e.message}")
    nil
  end
end
