# config/database.rb
require "sequel"

DB = Sequel.connect("sqlite://db/usuarios.db")
Sequel::Model.db = DB

puts "[DEBUG] Usando base de datos: sqlite://db/usuarios.db"
