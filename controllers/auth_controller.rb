# controllers/auth_controller.rb
require "sinatra/base"
require "sinatra/json"
require "securerandom"
require "json"

require_relative "../models/user"
require_relative "../models/auth_session"
require_relative "../models/password_reset_token"
require_relative "../utils/jwt_utils"

class AuthController < Sinatra::Base
  helpers Sinatra::JSON

  before do
    content_type :json
  end

  # POST /auth/sign-up
  post "/auth/sign-up" do
    body = JSON.parse(request.body.read) rescue {}
    %w[nombre apellido correo password].each { |k| halt 422, json(error: "Falta #{k}") unless body[k] }

    halt 409, json(error: "Correo ya registrado") if User.where(correo: body["correo"]).first

    user = User.new(
      nombre:   body["nombre"],
      apellido: body["apellido"],
      correo:   body["correo"],
      telefono: body["telefono"]
    )
    user.password = body["password"]
    user.save

    access, exp = JwtUtils.issue_token_with_exp({ sub: user.id, typ: "access" }, ttl_seconds: 24*3600)
    AuthSession.create(user_id: user.id, token: access, expires_at: Time.at(exp))

    json({ user: user.as_json, tokens: { access: access, expiresAt: exp } })
  end

  # === IMPORTANTE: Sign-in debe ser POST (no GET) ===
  # POST /auth/sign-in
  post "/auth/sign-in" do
    body = JSON.parse(request.body.read) rescue {}
    %w[correo password].each { |k| halt 422, json(error: "Falta #{k}") unless body[k] }

    user = User.where(correo: body["correo"]).first
    halt 401, json(error: "Credenciales inválidas") unless user&.valid_password?(body["password"])

    access, exp = JwtUtils.issue_token_with_exp({ sub: user.id, typ: "access" }, ttl_seconds: 24*3600)
    AuthSession.create(user_id: user.id, token: access, expires_at: Time.at(exp))

    json({ user: user.as_json, tokens: { access: access, expiresAt: exp } })
  end

  # Si alguien insiste en GET /auth/sign-in, respondemos 405 (método no permitido)
  get "/auth/sign-in" do
    halt 405, json(error: "Usa POST /auth/sign-in con JSON en el body")
  end

  # POST /auth/reset-password  (solicita código)
  post "/auth/reset-password" do
    body = JSON.parse(request.body.read) rescue {}
    email = body["correo"] or halt 422, json(error: "Falta correo")

    user = User.where(correo: email).first
    # En dev devolvemos token si existe el user (para probar sin correo)
    if user
      token = SecureRandom.hex(16)
      PasswordResetToken.where(user_id: user.id).delete
      PasswordResetToken.create(
        user_id:   user.id,
        token:     token,
        expira_at: Time.now + 30*60,
        usado:     false
      )
      json({ ok: true, reset_token: token }) and return
    end

    json({ ok: true })
  end

  # PUT /auth/confirm-password  (actualiza contraseña con el código)
  put "/auth/confirm-password" do
    body = JSON.parse(request.body.read) rescue {}
    token = body["token"]        or halt 422, json(error: "Falta token")
    pass  = body["new_password"] or halt 422, json(error: "Falta new_password")

    prt = PasswordResetToken.where(token: token, usado: false).first
    halt 400, json(error: "Token inválido") unless prt
    halt 400, json(error: "Token expirado") if prt.expired?

    user = User[prt.user_id] or halt 404, json(error: "Usuario no existe")
    user.password = pass
    user.save

    prt.update(usado: true)
    json({ ok: true })
  end

  # (Opcional) Mantén POST también por compatibilidad con apps que ya lo usen
  post "/auth/confirm-password" do
    call env.merge("REQUEST_METHOD" => "PUT")
  end

  # GET /auth/me  (devuelve el usuario autenticado leyendo el Bearer token)
  get "/auth/me" do
    auth = request.env["HTTP_AUTHORIZATION"].to_s
    halt 401, json(error: "No autorizado") unless auth.start_with?("Bearer ")
    token = auth.split(" ", 2)[1]

    payload = (JwtUtils.verify_token(token) rescue nil)
    halt 401, json(error: "Token inválido") unless payload && payload["sub"]

    user = User[payload["sub"]] or halt 404, json(error: "Usuario no existe")
    json(user: user.as_json)
  end
end
