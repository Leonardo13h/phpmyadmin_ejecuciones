USE mi_primera_base_datos;

-- Crear tabla optimizada para MySQL
CREATE TABLE IF NOT EXISTS clientes (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    edad TINYINT UNSIGNED CHECK (edad >= 18),
    ciudad VARCHAR(60) DEFAULT 'N/A',
    pais VARCHAR(60) DEFAULT 'N/A',
    fecha_registro DATE NOT NULL,
    categoria_cliente ENUM('Nuevo', 'Regular', 'Premium') DEFAULT 'Nuevo',
    compras_totales DECIMAL(10,2) DEFAULT 0.00,
    puntos_fidelidad INT UNSIGNED DEFAULT 0,
    INDEX idx_email (email),
    INDEX idx_pais_ciudad (pais, ciudad)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insertar datos (compatible con MySQL)
INSERT INTO clientes (nombre, apellido, email, edad, ciudad, pais, fecha_registro, categoria_cliente, compras_totales, puntos_fidelidad)
VALUES
('Juan', 'Pérez', 'juan.perez@example.com', 35, 'Madrid', 'España', '2020-01-15', 'Premium', 1250.50, 1250),
('María', 'Gómez', 'maria.gomez@example.com', 28, 'Barcelona', 'España', '2020-03-22', 'Regular', 850.00, 850),
('Carlos', 'López', 'carlos.lopez@example.com', 42, 'Buenos Aires', 'Argentina', '2019-11-05', 'Premium', 2100.75, 2100),
('Ana', 'Rodríguez', 'ana.rodriguez@example.com', 31, 'México DF', 'México', '2021-02-18', 'Regular', 600.25, 600),
('Luis', 'Martínez', 'luis.martinez@example.com', 25, 'Lima', 'Perú', '2021-05-30', 'Nuevo', 300.00, 300),
('Laura', 'Fernández', 'laura.fernandez@example.com', 45, 'Santiago', 'Chile', '2018-09-12', 'Premium', 3400.00, 3400),
('Pedro', 'Sánchez', 'pedro.sanchez@example.com', 38, 'Bogotá', 'Colombia', '2020-07-25', 'Regular', 950.50, 950),
('Sofía', 'Díaz', 'sofia.diaz@example.com', 29, 'Quito', 'Ecuador', '2021-04-10', 'Regular', 720.75, 720),
('Jorge', 'Hernández', 'jorge.hernandez@example.com', 50, 'Caracas', 'Venezuela', '2019-01-30', 'Premium', 4200.00, 4200),
('Marta', 'Ruiz', 'marta.ruiz@example.com', 33, 'Montevideo', 'Uruguay', '2021-01-05', 'Regular', 1100.00, 1100),
('Alfredo', 'Lopez', 'alfredo.lopez@example.com', 36, 'Valencia', 'Venezuela', '2022-02-15', 'Regular', 1400.00, 1400),
('Carla', 'Freites', 'carla.freites@example.com', 41, 'Valencia', 'Venezuela', '2023-05-25', 'Premium', 1380.00, 1380),
('Manuel', 'Mirabal', 'manuel.mirabal@example.com', 43, 'Guayaquil', 'Ecuador', '2017-08-21', 'Premium', 1560.00, 1560),
('Ricardo', 'Vargas', 'ricardo.vargas@example.com', 40, 'Lima', 'Perú', '2020-08-15', 'Premium', 3800.00, 3800),
('Diego', 'García', 'diego.garcia@example.com', 27, 'Valencia', 'Venezuela', '2024-01-12', 'Regular', 950.00, 950),
('Valeria', 'Morales', 'valeria.morales@example.com', 34, 'Maracay', 'Venezuela', '2023-11-08', 'Premium', 1850.75, 1850),
('Andrés', 'Blanco', 'andres.blanco@example.com', 29, 'Puerto La Cruz', 'Venezuela', '2024-03-15', 'Nuevo', 450.50, 450),
('Elena', 'Torres', 'elena.torres@example.com', 37, 'Valencia', 'España', '2023-09-20', 'Premium', 2650.00, 2650),
('Miguel', 'Ramos', 'miguel.ramos@example.com', 44, 'Sevilla', 'España', '2022-12-05', 'Premium', 3200.25, 3200),
('Camila', 'Ortega', 'camila.ortega@example.com', 26, 'Medellín', 'Colombia', '2024-02-28', 'Regular', 780.00, 780),
('Felipe', 'Castro', 'felipe.castro@example.com', 39, 'Cali', 'Colombia', '2023-06-18', 'Premium', 1950.80, 1950),
('Lucía', 'Silva', 'lucia.silva@example.com', 32, 'Rosario', 'Argentina', '2024-01-30', 'Regular', 1120.00, 1120),
('Gabriel', 'Navarro', 'gabriel.navarro@example.com', 48, 'Córdoba', 'Argentina', '2022-10-10', 'Premium', 4100.50, 4100),
('Isabella', 'Paredes', 'isabella.paredes@example.com', 23, 'Arequipa', 'Perú', '2024-04-05', 'Nuevo', 380.75, 380),
('Raúl', 'Cruz', 'raul.cruz@example.com', 41, 'Trujillo', 'Perú', '2023-07-22', 'Regular', 1420.00, 1420),
('Fernanda', 'Vega', 'fernanda.vega@example.com', 30, 'Guadalajara', 'Mexico', '2023-12-15', 'Premium', 2280.25, 2280),
('Óscar', 'Mendoza', 'oscar.mendoza@example.com', 35, 'Monterrey', 'Mexico', '2024-03-01', 'Regular', 980.00, 980),
('Paula', 'Fuentes', 'paula.fuentes@example.com', 28, 'Viña del Mar', 'Chile', '2023-08-14', 'Regular', 860.50, 860),
('Esteban', 'Ríos', 'esteban.rios@example.com', 46, 'Concepción', 'Chile', '2022-05-30', 'Premium', 3750.00, 3750),
('Gabriela', 'Alvarado', 'gabriela.alvarado@example.com', 24, 'Cuenca', 'Ecuador', '2024-02-10', 'Nuevo', 420.00, 420),
('Víctor', 'Zamora', 'victor.zamora@example.com', 52, 'Manta', 'Ecuador', '2023-04-25', 'Premium', 4550.75, 4550),
('Lorena', 'Acosta', 'lorena.acosta@example.com', 33, 'Valencia', 'Venezuela', '2024-05-01', 'Premium', 1670.00, 1670),
('Roberto', 'Lugo', 'roberto.lugo@example.com', 39, 'Naguanagua', 'Venezuela', '2023-10-18', 'Regular', 1050.25, 1050);