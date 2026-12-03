-- Modelo de base de datos: Paso a Paso (podómetro Android)
-- Motor: SQLite (administrado con Room) · Archivo: pasoapaso.db · Versión 1
--
-- Alumnos:
--   Oscar Yael Negrete Contreras  - Matrícula 26270284
--   Valeria García Calderón       - Matrícula 26270292
--
-- Este script equivale a las entidades Usuario y RegistroPasos de Room.
-- La app crea las tablas sola; el script sirve como documentación del
-- modelo y para probar las consultas en cualquier cliente SQLite.

CREATE TABLE IF NOT EXISTS usuarios (
    id            INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
    nombre        TEXT,                  -- nombre completo
    correo        TEXT,                  -- en minúsculas; se usa para iniciar sesión
    hash          TEXT,                  -- SHA-256(sal + contraseña), en Base64
    sal           TEXT,                  -- valor aleatorio de 16 bytes, en Base64
    peso          REAL    NOT NULL,      -- kilogramos
    estatura      INTEGER NOT NULL,      -- centímetros
    edad          INTEGER NOT NULL,      -- años
    longitudPaso  REAL    NOT NULL,      -- metros (por defecto 41.5 % de la estatura)
    meta          INTEGER NOT NULL       -- meta diaria de pasos
);

CREATE UNIQUE INDEX IF NOT EXISTS index_usuarios_correo
    ON usuarios (correo);

CREATE TABLE IF NOT EXISTS registros (
    id         INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
    usuarioId  INTEGER NOT NULL,         -- usuario dueño del registro
    fecha      TEXT,                     -- formato yyyy-MM-dd
    pasos      INTEGER NOT NULL,         -- pasos acumulados del día
    km         REAL    NOT NULL,         -- kilómetros (pasos x longitudPaso)
    kcal       INTEGER NOT NULL          -- calorías estimadas
);

CREATE UNIQUE INDEX IF NOT EXISTS index_registros_usuarioId_fecha
    ON registros (usuarioId, fecha);

-- Consultas que usa la aplicación

-- UsuarioDao.insertar: alta de cuenta (registro)
-- INSERT INTO usuarios (nombre, correo, hash, sal, peso, estatura, edad, longitudPaso, meta)
-- VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?);

-- UsuarioDao.buscarPorCorreo: inicio de sesión y recuperar contraseña
-- SELECT * FROM usuarios WHERE correo = ? LIMIT 1;

-- UsuarioDao.buscarPorId: pantallas Inicio, Historial y Perfil
-- SELECT * FROM usuarios WHERE id = ? LIMIT 1;

-- UsuarioDao.actualizar: guardar cambios en Perfil / nueva contraseña
-- UPDATE usuarios
--    SET nombre = ?, correo = ?, hash = ?, sal = ?, peso = ?,
--        estatura = ?, edad = ?, longitudPaso = ?, meta = ?
--  WHERE id = ?;

-- RegistroDao.delDia: pasos de hoy en la pantalla Inicio
-- SELECT * FROM registros WHERE usuarioId = ? AND fecha = ? LIMIT 1;

-- RegistroDao.guardar: el podómetro guarda o reemplaza el registro del día
-- INSERT OR REPLACE INTO registros (id, usuarioId, fecha, pasos, km, kcal)
-- VALUES (?, ?, ?, ?, ?, ?);

-- RegistroDao.todos: pantalla Historial (del más reciente al más antiguo)
-- SELECT * FROM registros WHERE usuarioId = ? ORDER BY fecha DESC;
