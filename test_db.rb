require 'sqlite3'

db = SQLite3::Database.new('D:/Dev/PROYPM-backend/db/app.db')  # misma ruta que arriba

tables = db.execute("SELECT name FROM sqlite_master WHERE type='table';")
puts "Tablas en esta BD:"
p tables
