# models/password_reset_token.rb
require "sequel"

class PasswordResetToken < Sequel::Model(:password_reset_tokens)
  plugin :timestamps, update_on_create: true

  def expired?
    expira_at && Time.now > expira_at
  end
end
