PRAGMA foreign_keys = ON;

-- =========================
-- BORRAR TABLAS SI EXISTEN
-- =========================

DROP TABLE IF EXISTS notificaciones;
DROP TABLE IF EXISTS consentimientos_usuario;
DROP TABLE IF EXISTS pago_detalle;
DROP TABLE IF EXISTS pagos;
DROP TABLE IF EXISTS proveedores_pago;
DROP TABLE IF EXISTS metodos_pago;

DROP TABLE IF EXISTS promo_pelicula_producto;
DROP TABLE IF EXISTS pedido_items_dulceria;
DROP TABLE IF EXISTS pedidos_dulceria;
DROP TABLE IF EXISTS inventario_dulceria;
DROP TABLE IF EXISTS productos_dulceria;
DROP TABLE IF EXISTS categorias_dulceria;

DROP TABLE IF EXISTS reserva_cupon;
DROP TABLE IF EXISTS cupon_codigos;
DROP TABLE IF EXISTS cupones;
DROP TABLE IF EXISTS tickets;
DROP TABLE IF EXISTS reserva_items;
DROP TABLE IF EXISTS reservas;
DROP TABLE IF EXISTS usuarios;

DROP TABLE IF EXISTS funcion_tarifa;
DROP TABLE IF EXISTS tarifas;
DROP TABLE IF EXISTS funcion_tipo_asiento_precio;
DROP TABLE IF EXISTS funciones;

DROP TABLE IF EXISTS peli_estado_ciudad;
DROP TABLE IF EXISTS estados_pelicula;
DROP TABLE IF EXISTS pelicula_genero;
DROP TABLE IF EXISTS generos;
-- movies ya existe en tu app, pero la recreamos igual
DROP TABLE IF EXISTS movies;

DROP TABLE IF EXISTS asientos;
DROP TABLE IF EXISTS tipos_asiento;
DROP TABLE IF EXISTS sala_tipo;
DROP TABLE IF EXISTS tipos_sala;
DROP TABLE IF EXISTS salas;
DROP TABLE IF EXISTS cines;
DROP TABLE IF EXISTS ciudades;

DROP TABLE IF EXISTS formatos;
DROP TABLE IF EXISTS idiomas;
DROP TABLE IF EXISTS clasificaciones;

-- =========================
-- CATALOGOS BASE
-- =========================

CREATE TABLE ciudades (
    id          INTEGER PRIMARY KEY,
    nombre      TEXT NOT NULL
);

CREATE TABLE cines (
    id          INTEGER PRIMARY KEY,
    id_ciudad   INTEGER NOT NULL,
    nombre      TEXT NOT NULL,
    direccion   TEXT,
    FOREIGN KEY (id_ciudad) REFERENCES ciudades(id)
);

CREATE TABLE salas (
    id          INTEGER PRIMARY KEY,
    id_cine     INTEGER NOT NULL,
    nombre      TEXT NOT NULL,
    capacidad   INTEGER NOT NULL,
    FOREIGN KEY (id_cine) REFERENCES cines(id)
);

CREATE TABLE tipos_sala (
    id          INTEGER PRIMARY KEY,
    nombre      TEXT NOT NULL
);

CREATE TABLE sala_tipo (
    id_sala         INTEGER NOT NULL,
    id_tipo_sala    INTEGER NOT NULL,
    PRIMARY KEY (id_sala, id_tipo_sala),
    FOREIGN KEY (id_sala) REFERENCES salas(id),
    FOREIGN KEY (id_tipo_sala) REFERENCES tipos_sala(id)
);

CREATE TABLE formatos (
    id          INTEGER PRIMARY KEY,
    nombre      TEXT NOT NULL -- 2D, 3D, ScreenX, Xtreme, VIP
);

CREATE TABLE idiomas (
    id          INTEGER PRIMARY KEY,
    nombre      TEXT NOT NULL -- Doblada, Subtitulada, Inglés
);

CREATE TABLE clasificaciones (
    id          INTEGER PRIMARY KEY,
    codigo      TEXT NOT NULL, -- APT, +14, +18
    descripcion TEXT
);

CREATE TABLE tipos_asiento (
    id          INTEGER PRIMARY KEY,
    nombre      TEXT NOT NULL -- Regular, VIP, Discapacidad
);

CREATE TABLE asientos (
    id              INTEGER PRIMARY KEY,
    id_sala         INTEGER NOT NULL,
    fila            TEXT NOT NULL,
    numero          INTEGER NOT NULL,
    id_tipo_asiento INTEGER NOT NULL,
    es_accesible    INTEGER NOT NULL DEFAULT 0, -- 1 = sí, 0 = no
    UNIQUE (id_sala, fila, numero),
    FOREIGN KEY (id_sala) REFERENCES salas(id),
    FOREIGN KEY (id_tipo_asiento) REFERENCES tipos_asiento(id)
);

-- =========================
-- PELICULAS & ESTADOS
-- =========================

-- Tabla sencilla para el front (ya la usas)
CREATE TABLE movies (
    id          INTEGER PRIMARY KEY,
    title       TEXT NOT NULL,
    image_path  TEXT NOT NULL,
    estreno     INTEGER NOT NULL DEFAULT 0, -- 1 = true, 0 = false
    synopsis    TEXT
);

CREATE TABLE generos (
    id          INTEGER PRIMARY KEY,
    nombre      TEXT NOT NULL
);

CREATE TABLE pelicula_genero (
    id_pelicula INTEGER NOT NULL,
    id_genero   INTEGER NOT NULL,
    PRIMARY KEY (id_pelicula, id_genero),
    FOREIGN KEY (id_pelicula) REFERENCES movies(id),
    FOREIGN KEY (id_genero) REFERENCES generos(id)
);

CREATE TABLE estados_pelicula (
    id          INTEGER PRIMARY KEY,
    nombre      TEXT NOT NULL -- CARTELERA, PREVENTA, PROXIMO, RETIRADA
);

CREATE TABLE peli_estado_ciudad (
    id              INTEGER PRIMARY KEY,
    id_pelicula     INTEGER NOT NULL,
    id_ciudad       INTEGER NOT NULL,
    id_estado       INTEGER NOT NULL,
    etiqueta        TEXT,          -- por ejemplo "PREVENTA"
    fecha_inicio    DATE,
    fecha_fin       DATE,
    UNIQUE (id_pelicula, id_ciudad, id_estado),
    FOREIGN KEY (id_pelicula) REFERENCES movies(id),
    FOREIGN KEY (id_ciudad)   REFERENCES ciudades(id),
    FOREIGN KEY (id_estado)   REFERENCES estados_pelicula(id)
);

-- =========================
-- FUNCIONES & PRECIOS
-- =========================

CREATE TABLE funciones (
    id              INTEGER PRIMARY KEY,
    id_sala         INTEGER NOT NULL,
    id_pelicula     INTEGER NOT NULL,
    id_formato      INTEGER NOT NULL,
    id_idioma       INTEGER NOT NULL,
    fecha           DATE    NOT NULL,
    hora            TEXT    NOT NULL, -- "18:30"
    FOREIGN KEY (id_sala)     REFERENCES salas(id),
    FOREIGN KEY (id_pelicula) REFERENCES movies(id),
    FOREIGN KEY (id_formato)  REFERENCES formatos(id),
    FOREIGN KEY (id_idioma)   REFERENCES idiomas(id)
);

CREATE TABLE funcion_tipo_asiento_precio (
    id_funcion      INTEGER NOT NULL,
    id_tipo_asiento INTEGER NOT NULL,
    precio          REAL    NOT NULL,
    PRIMARY KEY (id_funcion, id_tipo_asiento),
    FOREIGN KEY (id_funcion)      REFERENCES funciones(id),
    FOREIGN KEY (id_tipo_asiento) REFERENCES tipos_asiento(id)
);

CREATE TABLE tarifas (
    id              INTEGER PRIMARY KEY,
    nombre          TEXT NOT NULL,
    descripcion     TEXT,
    es_promocional  INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE funcion_tarifa (
    id_funcion  INTEGER NOT NULL,
    id_tarifa   INTEGER NOT NULL,
    precio      REAL    NOT NULL,
    PRIMARY KEY (id_funcion, id_tarifa),
    FOREIGN KEY (id_funcion) REFERENCES funciones(id),
    FOREIGN KEY (id_tarifa)  REFERENCES tarifas(id)
);

-- =========================
-- USUARIOS, RESERVAS, TICKETS, CUPONES
-- =========================

CREATE TABLE usuarios (
    id              INTEGER PRIMARY KEY,
    nombre          TEXT NOT NULL,
    email           TEXT NOT NULL UNIQUE,
    password_hash   TEXT NOT NULL,
    telefono        TEXT
);

CREATE TABLE reservas (
    id              INTEGER PRIMARY KEY,
    id_usuario      INTEGER NOT NULL,
    id_funcion      INTEGER NOT NULL,
    fecha_reserva   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    estado          TEXT NOT NULL DEFAULT 'PENDIENTE', -- CONFIRMADA, CANCELADA
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id),
    FOREIGN KEY (id_funcion) REFERENCES funciones(id)
);

CREATE TABLE reserva_items (
    id              INTEGER PRIMARY KEY,
    id_reserva      INTEGER NOT NULL,
    id_asiento      INTEGER NOT NULL,
    id_tarifa       INTEGER,
    precio          REAL NOT NULL,
    UNIQUE (id_reserva, id_asiento),
    FOREIGN KEY (id_reserva) REFERENCES reservas(id),
    FOREIGN KEY (id_asiento) REFERENCES asientos(id),
    FOREIGN KEY (id_tarifa)  REFERENCES tarifas(id)
);

CREATE TABLE tickets (
    id                  INTEGER PRIMARY KEY,
    codigo              TEXT NOT NULL UNIQUE,
    id_reserva_item     INTEGER NOT NULL,
    fecha_emision       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_reserva_item) REFERENCES reserva_items(id)
);

CREATE TABLE cupones (
    id              INTEGER PRIMARY KEY,
    nombre          TEXT NOT NULL,
    descripcion     TEXT,
    tipo            TEXT NOT NULL, -- PORCENTAJE, MONTO_FIJO
    valor           REAL NOT NULL,
    fecha_inicio    DATE,
    fecha_fin       DATE,
    uso_maximo      INTEGER
);

CREATE TABLE cupon_codigos (
    id              INTEGER PRIMARY KEY,
    id_cupon        INTEGER NOT NULL,
    codigo          TEXT NOT NULL UNIQUE,
    usos_restantes  INTEGER,
    FOREIGN KEY (id_cupon) REFERENCES cupones(id)
);

CREATE TABLE reserva_cupon (
    id_reserva      INTEGER NOT NULL,
    id_cupon_codigo INTEGER NOT NULL,
    descuento       REAL NOT NULL,
    PRIMARY KEY (id_reserva, id_cupon_codigo),
    FOREIGN KEY (id_reserva)      REFERENCES reservas(id),
    FOREIGN KEY (id_cupon_codigo) REFERENCES cupon_codigos(id)
);

-- =========================
-- DULCERIA & PROMOS
-- =========================

CREATE TABLE categorias_dulceria (
    id          INTEGER PRIMARY KEY,
    nombre      TEXT NOT NULL
);

CREATE TABLE productos_dulceria (
    id              INTEGER PRIMARY KEY,
    id_categoria    INTEGER NOT NULL,
    nombre          TEXT NOT NULL,
    precio          REAL NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES categorias_dulceria(id)
);

CREATE TABLE inventario_dulceria (
    id              INTEGER PRIMARY KEY,
    id_cine         INTEGER NOT NULL,
    id_producto     INTEGER NOT NULL,
    stock           INTEGER NOT NULL,
    UNIQUE (id_cine, id_producto),
    FOREIGN KEY (id_cine)     REFERENCES cines(id),
    FOREIGN KEY (id_producto) REFERENCES productos_dulceria(id)
);

CREATE TABLE pedidos_dulceria (
    id              INTEGER PRIMARY KEY,
    id_reserva      INTEGER,
    id_usuario      INTEGER NOT NULL,
    fecha_pedido    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    estado          TEXT NOT NULL DEFAULT 'PENDIENTE',
    FOREIGN KEY (id_reserva) REFERENCES reservas(id),
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id)
);

CREATE TABLE pedido_items_dulceria (
    id                  INTEGER PRIMARY KEY,
    id_pedido           INTEGER NOT NULL,
    id_producto         INTEGER NOT NULL,
    cantidad            INTEGER NOT NULL,
    precio_unitario     REAL NOT NULL,
    FOREIGN KEY (id_pedido)   REFERENCES pedidos_dulceria(id),
    FOREIGN KEY (id_producto) REFERENCES productos_dulceria(id)
);

CREATE TABLE promo_pelicula_producto (
    id              INTEGER PRIMARY KEY,
    id_pelicula     INTEGER NOT NULL,
    id_producto     INTEGER NOT NULL,
    descripcion     TEXT,
    FOREIGN KEY (id_pelicula) REFERENCES movies(id),
    FOREIGN KEY (id_producto) REFERENCES productos_dulceria(id)
);

-- =========================
-- PAGOS, CONSENTIMIENTOS, NOTIFICACIONES
-- =========================

CREATE TABLE metodos_pago (
    id          INTEGER PRIMARY KEY,
    nombre      TEXT NOT NULL
);

CREATE TABLE proveedores_pago (
    id          INTEGER PRIMARY KEY,
    nombre      TEXT NOT NULL
);

CREATE TABLE pagos (
    id                  INTEGER PRIMARY KEY,
    id_reserva          INTEGER,
    id_pedido_dulceria  INTEGER,
    id_metodo_pago      INTEGER NOT NULL,
    id_proveedor_pago   INTEGER,
    monto               REAL NOT NULL,
    moneda              TEXT NOT NULL DEFAULT 'PEN',
    estado              TEXT NOT NULL, -- APROBADO, RECHAZADO, PENDIENTE
    fecha_pago          DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_reserva)         REFERENCES reservas(id),
    FOREIGN KEY (id_pedido_dulceria) REFERENCES pedidos_dulceria(id),
    FOREIGN KEY (id_metodo_pago)     REFERENCES metodos_pago(id),
    FOREIGN KEY (id_proveedor_pago)  REFERENCES proveedores_pago(id)
);

CREATE TABLE pago_detalle (
    id              INTEGER PRIMARY KEY,
    id_pago         INTEGER NOT NULL,
    phone           TEXT,
    documento       TEXT,
    verif_code      TEXT,
    last4           TEXT,
    payload_json    TEXT, -- datos crudos del proveedor
    FOREIGN KEY (id_pago) REFERENCES pagos(id)
);

CREATE TABLE consentimientos_usuario (
    id              INTEGER PRIMARY KEY,
    id_usuario      INTEGER NOT NULL,
    tipo            TEXT NOT NULL, -- TOS, PRIVACIDAD, MARKETING, etc.
    aceptado        INTEGER NOT NULL, -- 1 = sí, 0 = no
    fecha           DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id)
);

CREATE TABLE notificaciones (
    id              INTEGER PRIMARY KEY,
    id_usuario      INTEGER NOT NULL,
    titulo          TEXT NOT NULL,
    cuerpo          TEXT NOT NULL,
    leida           INTEGER NOT NULL DEFAULT 0,
    fecha           DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id)
);
