# models/auth_session.rb
require "sequel"

class AuthSession < Sequel::Model(:auth_sessions)
  plugin :timestamps, update_on_create: true
end
