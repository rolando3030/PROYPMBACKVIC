PRAGMA foreign_keys = OFF;

-- =========================
-- LIMPIAR TODAS LAS TABLAS
-- =========================
DELETE FROM notificaciones;
DELETE FROM consentimientos_usuario;
DELETE FROM pago_detalle;
DELETE FROM pagos;
DELETE FROM proveedores_pago;
DELETE FROM metodos_pago;

DELETE FROM promo_pelicula_producto;
DELETE FROM pedido_items_dulceria;
DELETE FROM pedidos_dulceria;
DELETE FROM inventario_dulceria;
DELETE FROM productos_dulceria;
DELETE FROM categorias_dulceria;

DELETE FROM reserva_cupon;
DELETE FROM cupon_codigos;
DELETE FROM cupones;
DELETE FROM tickets;
DELETE FROM reserva_items;
DELETE FROM reservas;
DELETE FROM usuarios;

DELETE FROM funcion_tarifa;
DELETE FROM tarifas;
DELETE FROM funcion_tipo_asiento_precio;
DELETE FROM funciones;

DELETE FROM peli_estado_ciudad;
DELETE FROM estados_pelicula;
DELETE FROM pelicula_genero;
DELETE FROM generos;
DELETE FROM movies;

DELETE FROM asientos;
DELETE FROM tipos_asiento;
DELETE FROM sala_tipo;
DELETE FROM tipos_sala;
DELETE FROM salas;
DELETE FROM cines;
DELETE FROM ciudades;

DELETE FROM formatos;
DELETE FROM idiomas;
DELETE FROM clasificaciones;

PRAGMA foreign_keys = ON;

-- =========================
-- CIUDADES
-- =========================
INSERT INTO ciudades (id, nombre) VALUES
  (1, 'Lima'),
  (2, 'Trujillo'),
  (3, 'Arequipa'),
  (4, 'Piura');

-- =========================
-- CINES
-- =========================
INSERT INTO cines (id, id_ciudad, nombre, direccion) VALUES
  (1, 1, 'CineStar San Miguel',       'Av. La Marina 2000, San Miguel, Lima'),
  (2, 1, 'CineStar Centro Cívico',    'Av. Garcilaso de la Vega 1348, Cercado, Lima'),
  (3, 1, 'CineStar Mall del Sur',     'Av. Los Lirios 305, San Juan de Miraflores, Lima'),
  (4, 2, 'CineStar Real Plaza Trujillo','Av. América Oeste 750, Trujillo');

-- =========================
-- SALAS
-- =========================
INSERT INTO salas (id, id_cine, nombre, capacidad) VALUES
  (1, 1, 'Sala 1 - San Miguel',     180),
  (2, 1, 'Sala 3D - San Miguel',    120),
  (3, 2, 'Sala XTREME - Cívico',    220),
  (4, 3, 'Sala VIP - Mall del Sur',  80);

-- =========================
-- TIPOS_SALA
-- =========================
INSERT INTO tipos_sala (id, nombre) VALUES
  (1, 'REGULAR 2D'),
  (2, '3D'),
  (3, 'XTREME'),
  (4, 'VIP');

-- =========================
-- SALA_TIPO (relación M:N simplificada, 1 tipo por sala)
-- =========================
INSERT INTO sala_tipo (id_sala, id_tipo_sala) VALUES
  (1, 1),
  (2, 2),
  (3, 3),
  (4, 4);

-- =========================
-- FORMATOS
-- =========================
INSERT INTO formatos (id, nombre) VALUES
  (1, '2D'),
  (2, '3D'),
  (3, 'XTREME'),
  (4, 'SCREENX');

-- =========================
-- IDIOMAS
-- =========================
INSERT INTO idiomas (id, nombre) VALUES
  (1, 'DOBLADA'),
  (2, 'SUBTITULADA'),
  (3, 'INGLÉS'),
  (4, 'CASTELLANO');

-- =========================
-- CLASIFICACIONES
-- =========================
INSERT INTO clasificaciones (id, codigo, descripcion) VALUES
  (1, 'APT',  'Apta para todo público'),
  (2, '+7',   'Mayores de 7 años'),
  (3, '+14',  'Mayores de 14 años'),
  (4, '+18',  'Solo adultos');

-- =========================
-- TIPOS_ASIENTO
-- =========================
INSERT INTO tipos_asiento (id, nombre) VALUES
  (1, 'NORMAL'),
  (2, 'PAREJA'),
  (3, 'DISCAPACIDAD'),
  (4, 'PREMIUM');

-- =========================
-- ASIENTOS
-- =========================
INSERT INTO asientos (id, id_sala, fila, numero, id_tipo_asiento, es_accesible) VALUES
  (1, 1, 'A', 1, 1, 0),
  (2, 1, 'A', 2, 1, 0),
  (3, 1, 'B', 3, 2, 0),
  (4, 4, 'C', 5, 4, 1);

-- =========================
-- MOVIES (incluye OPPENHEIMER)
-- =========================
INSERT INTO movies (id, title, image_path, estreno, synopsis) VALUES
  (1,
   'AVENGERS ENDGAME',
   'assets/images/Avengers.jpg',
   0,
   'Los Vengadores restantes se unen para revertir el chasquido de Thanos y restaurar el universo.'
  ),
  (2,
   '¿Y DÓNDE ESTÁN LAS RUBIAS?',
   'assets/images/Rubias.jpg',
   0,
   'Dos agentes se infiltran como millonarias para resolver un secuestro en una comedia de enredos.'
  ),
  (3,
   'MISIÓN IMPOSIBLE 8',
   'assets/images/MI8.jpg',
   1,
   'Ethan Hunt regresa para su misión más peligrosa.'
  ),
  (4,
   'OPPENHEIMER',
   'assets/images/Oppenheimer.jpg',
   1,
   'La historia de J. Robert Oppenheimer y el desarrollo del proyecto de la primera bomba atómica.'
  );

-- =========================
-- GENEROS
-- =========================
INSERT INTO generos (id, nombre) VALUES
  (1, 'Acción'),
  (2, 'Comedia'),
  (3, 'Drama'),
  (4, 'Ciencia Ficción');

-- =========================
-- PELICULA_GENERO
-- =========================
INSERT INTO pelicula_genero (id_pelicula, id_genero) VALUES
  (1, 1), -- Avengers - Acción
  (2, 2), -- Rubias - Comedia
  (3, 1), -- Misión Imposible - Acción
  (4, 3); -- Oppenheimer - Drama

-- =========================
-- ESTADOS_PELICULA
-- =========================
INSERT INTO estados_pelicula (id, nombre) VALUES
  (1, 'CARTELERA'),
  (2, 'PREVENTA'),
  (3, 'PRÓXIMO ESTRENO'),
  (4, 'RETIRADA');

-- =========================
-- PELI_ESTADO_CIUDAD
-- =========================
INSERT INTO peli_estado_ciudad (id, id_pelicula, id_ciudad, id_estado, etiqueta, fecha_inicio, fecha_fin) VALUES
  (1, 1, 1, 1, 'CARTELERA', '2025-11-01', '2025-12-01'),
  (2, 3, 1, 2, 'PREVENTA',  '2025-11-10', '2025-12-10'),
  (3, 4, 1, 2, 'PREVENTA',  '2025-11-15', '2025-12-15'),
  (4, 2, 2, 1, 'CARTELERA', '2025-11-05', '2025-12-05');

-- =========================
-- FUNCIONES
-- =========================
INSERT INTO funciones (id, id_sala, id_pelicula, id_formato, id_idioma, fecha, hora) VALUES
  (1, 1, 1, 1, 1, '2025-11-20', '18:00'),
  (2, 2, 4, 2, 2, '2025-11-20', '21:00'),
  (3, 3, 3, 3, 1, '2025-11-21', '19:30'),
  (4, 4, 2, 1, 1, '2025-11-21', '16:00');

-- =========================
-- FUNCION_TIPO_ASIENTO_PRECIO
-- =========================
INSERT INTO funcion_tipo_asiento_precio (id_funcion, id_tipo_asiento, precio) VALUES
  (1, 1, 19.50),
  (1, 2, 25.00),
  (2, 1, 22.00),
  (4, 4, 30.00);

-- =========================
-- TARIFAS
-- =========================
INSERT INTO tarifas (id, nombre, descripcion, es_promocional) VALUES
  (1, 'General',     'Tarifa general para todo público', 0),
  (2, 'Estudiante',  'Descuento presentando carnet',    1),
  (3, 'Matiné',      'Precio especial funciones mañana',1),
  (4, 'Promo 2x1',   'Promoción 2x1 días lunes',        1);

-- =========================
-- FUNCION_TARIFA
-- =========================
INSERT INTO funcion_tarifa (id_funcion, id_tarifa, precio) VALUES
  (1, 1, 19.50),
  (1, 2, 15.00),
  (2, 1, 22.00),
  (3, 3, 16.00);

-- =========================
-- USUARIOS
-- =========================
INSERT INTO usuarios (id, nombre, email, password_hash, telefono) VALUES
  (1, 'Renato Paredes',  'renato.paredes@cineapp.pe',  'hash_renato',  '999111222'),
  (2, 'Lucero Chavez',   'lucero.chavez@cineapp.pe',   'hash_lucero',  '988777666'),
  (3, 'Jorge Salas',     'jorge.salas@cineapp.pe',     'hash_jorge',   '985123456'),
  (4, 'Valeria Huamán',  'valeria.huaman@cineapp.pe',  'hash_valeria', '987654321');

-- =========================
-- RESERVAS
-- =========================
INSERT INTO reservas (id, id_usuario, id_funcion, fecha_reserva, estado) VALUES
  (1, 1, 1, '2025-11-18T20:00:00', 'CONFIRMADA'),
  (2, 2, 2, '2025-11-18T20:10:00', 'PENDIENTE'),
  (3, 3, 3, '2025-11-19T09:30:00', 'CONFIRMADA'),
  (4, 4, 4, '2025-11-19T10:00:00', 'CANCELADA');

-- =========================
-- RESERVA_ITEMS
-- =========================
INSERT INTO reserva_items (id, id_reserva, id_asiento, id_tarifa, precio) VALUES
  (1, 1, 1, 1, 19.50),
  (2, 1, 2, 1, 19.50),
  (3, 3, 3, 3, 16.00),
  (4, 4, 4, 4, 21.00);

-- =========================
-- TICKETS
-- =========================
INSERT INTO tickets (id, codigo, id_reserva_item, fecha_emision) VALUES
  (1, 'TCK-AV-0001', 1, '2025-11-18T20:05:00'),
  (2, 'TCK-AV-0002', 2, '2025-11-18T20:05:10'),
  (3, 'TCK-MI8-0001',3, '2025-11-19T09:35:00'),
  (4, 'TCK-RUB-0001',4, '2025-11-19T10:05:00');

-- =========================
-- CUPONES
-- =========================
INSERT INTO cupones (id, nombre, descripcion, tipo, valor, fecha_inicio, fecha_fin, uso_maximo) VALUES
  (1, 'BIENVENIDA10', 'Descuento de bienvenida 10%', 'PORCENTAJE', 10.0, '2025-11-01', '2025-12-31', 100),
  (2, 'FIESTA5',      'Descuento fijo de S/ 5',      'MONTO_FIJO', 5.0, '2025-11-10', '2025-11-30', 50),
  (3, '2X1LUNES',     '2x1 válido solo lunes',       'PORCENTAJE', 50.0,'2025-11-01', '2025-12-31', 200),
  (4, 'VIP20',        '20% en salas VIP',            'PORCENTAJE', 20.0,'2025-11-15', '2025-12-31', 80);

-- =========================
-- CUPON_CODIGOS
-- =========================
INSERT INTO cupon_codigos (id, id_cupon, codigo, usos_restantes) VALUES
  (1, 1, 'BIENVENIDA10-001', 10),
  (2, 1, 'BIENVENIDA10-002', 10),
  (3, 2, 'FIESTA5-TRUJI',     5),
  (4, 4, 'VIP20-LIMA',        20);

-- =========================
-- RESERVA_CUPON
-- =========================
INSERT INTO reserva_cupon (id_reserva, id_cupon_codigo, descuento) VALUES
  (1, 1, 3.50),
  (2, 2, 2.00),
  (3, 3, 5.00),
  (4, 4, 4.20);

-- =========================
-- CATEGORIAS_DULCERIA
-- =========================
INSERT INTO categorias_dulceria (id, nombre) VALUES
  (1, 'Cancha'),
  (2, 'Bebidas'),
  (3, 'Dulces'),
  (4, 'Combos');

-- =========================
-- PRODUCTOS_DULCERIA
-- =========================
INSERT INTO productos_dulceria (id, id_categoria, nombre, precio) VALUES
  (1, 1, 'Cancha gigante salada', 16.00),
  (2, 2, 'Gaseosa grande',        10.00),
  (3, 3, 'Chocolate peruano',      7.50),
  (4, 4, 'Combo pareja (cancha + 2 gaseosas)', 28.90);

-- =========================
-- INVENTARIO_DULCERIA
-- =========================
INSERT INTO inventario_dulceria (id, id_cine, id_producto, stock) VALUES
  (1, 1, 1, 100),
  (2, 1, 2, 80),
  (3, 2, 3, 60),
  (4, 3, 4, 40);

-- =========================
-- PEDIDOS_DULCERIA
-- =========================
INSERT INTO pedidos_dulceria (id, id_reserva, id_usuario, fecha_pedido, estado) VALUES
  (1, 1, 1, '2025-11-18T20:10:00', 'PAGADO'),
  (2, 2, 2, '2025-11-18T20:15:00', 'PENDIENTE'),
  (3, 3, 3, '2025-11-19T09:40:00', 'PAGADO'),
  (4, 4, 4, '2025-11-19T10:10:00', 'CANCELADO');

-- =========================
-- PEDIDO_ITEMS_DULCERIA
-- =========================
INSERT INTO pedido_items_dulceria (id, id_pedido, id_producto, cantidad, precio_unitario) VALUES
  (1, 1, 1, 1, 16.00),
  (2, 1, 2, 2, 10.00),
  (3, 3, 3, 1, 7.50),
  (4, 2, 4, 1, 28.90);

-- =========================
-- PROMO_PELICULA_PRODUCTO
-- =========================
INSERT INTO promo_pelicula_producto (id, id_pelicula, id_producto, descripcion) VALUES
  (1, 1, 4, 'Combo especial Avengers en salas de Lima'),
  (2, 3, 1, 'Cancha gigante a precio promo en funciones de Misión Imposible'),
  (3, 4, 2, 'Gaseosa grande con descuento en funciones de Oppenheimer'),
  (4, 2, 3, 'Chocolate peruano de cortesía en funciones seleccionadas');

-- =========================
-- METODOS_PAGO
-- =========================
INSERT INTO metodos_pago (id, nombre) VALUES
  (1, 'Tarjeta de crédito'),
  (2, 'Tarjeta de débito'),
  (3, 'Yape'),
  (4, 'Plin');

-- =========================
-- PROVEEDORES_PAGO
-- =========================
INSERT INTO proveedores_pago (id, nombre) VALUES
  (1, 'Niubiz'),
  (2, 'Culqi'),
  (3, 'Yape'),
  (4, 'Plin');

-- =========================
-- PAGOS
-- =========================
INSERT INTO pagos (id, id_reserva, id_pedido_dulceria, id_metodo_pago, id_proveedor_pago, monto, moneda, estado, fecha_pago) VALUES
  (1, 1, 1, 1, 1, 45.00, 'PEN', 'APROBADO',  '2025-11-18T20:12:00'),
  (2, 2, 2, 3, 3, 19.50, 'PEN', 'PENDIENTE', '2025-11-18T20:18:00'),
  (3, 3, 3, 2, 2, 50.00, 'PEN', 'APROBADO',  '2025-11-19T09:45:00'),
  (4, NULL, 4, 4, 4, 28.90, 'PEN', 'RECHAZADO','2025-11-19T10:15:00');

-- =========================
-- PAGO_DETALLE
-- =========================
INSERT INTO pago_detalle (id, id_pago, phone, documento, verif_code, last4, payload_json) VALUES
  (1, 1, '999111222', 'DNI 12345678', 'ABC123', '4242', '{"tx":"ok"}'),
  (2, 2, '988777666', 'DNI 87654321', 'XYZ999', '1111', '{"tx":"pending"}'),
  (3, 3, '985123456', 'CE 10203040', 'QWE456', '5555', '{"tx":"ok"}'),
  (4, 4, '987654321', 'DNI 55443322', 'ERR001', '0000', '{"tx":"fail"}');

-- =========================
-- CONSENTIMIENTOS_USUARIO
-- =========================
INSERT INTO consentimientos_usuario (id, id_usuario, tipo, aceptado, fecha) VALUES
  (1, 1, 'TOS',         1, '2025-11-10T10:00:00'),
  (2, 1, 'PRIVACIDAD',  1, '2025-11-10T10:01:00'),
  (3, 2, 'TOS',         1, '2025-11-11T09:30:00'),
  (4, 3, 'MARKETING',   0, '2025-11-11T09:35:00');

-- =========================
-- NOTIFICACIONES
-- =========================
INSERT INTO notificaciones (id, id_usuario, titulo, cuerpo, leida, fecha) VALUES
  (1, 1, '¡Gracias por tu compra!', 'Tu entrada para Avengers ha sido confirmada.', 0, '2025-11-18T20:06:00'),
  (2, 2, 'Recuerda completar tu pago', 'Tu reserva para Oppenheimer sigue pendiente.', 0, '2025-11-18T20:20:00'),
  (3, 3, 'Promo en dulcería', 'Tienes un descuento disponible en combos este fin de semana.', 1, '2025-11-19T09:50:00'),
  (4, 4, 'Reserva cancelada', 'Tu reserva para ¿Y dónde están las rubias? fue cancelada.', 1, '2025-11-19T10:20:00');
