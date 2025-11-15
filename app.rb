# app.rb
require "sinatra/base"
require "sinatra/json"
require "dotenv/load"
require "rack/cors"

require_relative "config/database"

# Cargar SOLO estos modelos
require_relative "models/user"
require_relative "models/auth_session"
require_relative "models/password_reset_token"

require_relative "utils/jwt_utils"
require_relative "controllers/auth_controller"

class App < Sinatra::Base
  # CORS (sin credenciales y con origenes abiertos)
  use Rack::Cors do
    allow do
      origins "*"
      resource "*",
               headers: :any,
               methods: [:get, :post, :put, :patch, :delete, :options],
               credentials: false
    end
  end

  before { content_type :json }

  get "/health" do
    json ok: true
  end

  # Monta sólo rutas de AUTH
  use AuthController

  # Preflight OPTIONS
  options "*" do
    response.headers["Allow"] = "GET,POST,PUT,PATCH,DELETE,OPTIONS"
    response.headers["Access-Control-Allow-Headers"] = "Content-Type, Authorization"
    200
  end

  # Arranque embebido con puma/rackup
  run! if app_file == $PROGRAM_NAME
end
