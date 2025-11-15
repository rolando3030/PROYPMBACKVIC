# utils/jwt_utils.rb
require "jwt"

module JwtUtils
  SECRET = ENV.fetch("JWT_SECRET", "dev_secret_change_me")

  def self.issue_token_with_exp(payload, ttl_seconds:)
    exp = Time.now.to_i + ttl_seconds
    token = JWT.encode(payload.merge({ exp: exp }), SECRET, "HS256")
    [token, exp]
  end

  def self.decode(token)
    JWT.decode(token, SECRET, true, { algorithm: "HS256" }).first
  rescue JWT::DecodeError
    nil
  end
end
