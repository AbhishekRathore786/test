# app/lib/json_web_token.rb
class JsonWebToken
  class << self
    # 24 hours expiry (adjust as needed)
    def encode(payload, exp = 24.hours.from_now)
      payload[:exp] = exp.to_i
      JWT.encode(payload, secret_key)
    end

    def decode(token)
      body = JWT.decode(token, secret_key)[0]
      HashWithIndifferentAccess.new(body)
    rescue JWT::ExpiredSignature, JWT::VerificationError, JWT::DecodeError => e
      # bubble up as nil or raise custom error handled by authorize_request
      nil
    end

    private

    def secret_key
      Rails.application.secret_key_base
    end
  end
end
