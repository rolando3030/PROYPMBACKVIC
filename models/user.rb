# models/user.rb
require "sequel"
require "bcrypt"

class User < Sequel::Model(:users)
  plugin :timestamps, update_on_create: true

  def password=(plain)
    self.password_hash = BCrypt::Password.create(plain)
  end

  def valid_password?(plain)
    return false unless password_hash
    BCrypt::Password.new(password_hash) == plain
  end

  def as_json
    {
      id: id,
      nombre: nombre,
      apellido: apellido,
      correo: correo,
      telefono: telefono
    }
  end
end
