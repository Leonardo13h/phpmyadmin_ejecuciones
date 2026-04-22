CREATE DATABASE nombre_base_datos CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE USER 'nuevo_usuario'@'localhost' IDENTIFIED BY 'password_fuerte';

GRANT ALL ON nombre_base_datos.* TO 'nuevo_usuario'@'localhost';

FLUSH PRIVILEGES;

-- En CREATE TABLE nueva:
USE nombre_base_datos;

CREATE TABLE IF NOT EXISTS productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    stock INT NOT NULL DEFAULT 0,
    categoria VARCHAR(50)
) ENGINE=InnoDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Agregar a tabla existente:
ALTER TABLE productos 
ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP;

-- Prueba funcional:
INSERT INTO productos (nombre, descripcion, precio, stock, categoria)
VALUES (
    'Laptop gamer',
    'Laptop para juegos con tarjeta dedicada',
    899.99,
    5,
    'Electrónicos'
);

UPDATE productos SET stock= 85 WHERE id = 1;

INSERT INTO productos (nombre, descripcion, precio, stock, categoria) VALUES
('Laptop Dell', 'Procesador i7, 16GB RAM', 850.00, 10, 'Electrónicos'),
('Mouse Logitech', 'Inalámbrico, 1600 DPI', 25.50, 50, 'Electrónicos'),
('Mesa de Oficina', 'Madera, 120x60cm', 150.00, 5, 'muebles'),
('Cuaderno espiral', '90 hojas, rayado', 3.50, 100, 'Papelería'),
('Silla ergonómica', 'Ajustable en altura', 220.00, 8, 'muebles'),
('Laptop Dell XPS 13', 'Portátil ultraligero con procesador Intel Core i7, 16GB RAM, 512GB SSD', 1299.99, 15, 'portatil'),
('PC Gaming CyberPowerPC', 'Escritorio gamer con AMD Ryzen 5 5600X, RTX 3060, 16GB RAM, 1TB SSD', 1199.99, 8, 'gaming'),
('Monitor ASUS 27" 4K', 'Pantalla IPS 4K UHD 60Hz con FreeSync y HDR', 349.99, 25, 'monitor'),
('Teclado Mecánico Razer', 'Teclado gaming RGB con switches ópticos, inalámbrico', 179.99, 30, 'gaming'),
('Mouse Logitech MX Master 3', 'Ratón ergonómico inalámbrico multi-dispositivo', 99.99, 40, 'computacion'),
('SSD Samsung 970 EVO 1TB', 'Unidad de estado sólido NVMe PCIe 4.0', 129.99, 50, 'computacion'),
('RAM Corsair Vengeance 32GB', 'Kit DDR4 3200MHz (2x16GB) para gaming', 149.99, 20, 'gaming'),
('Tablet iPad Air 2022', '10.9" con chip M1, 64GB, WiFi + Cellular', 599.99, 12, 'computacion'),
('Tarjeta Gráfica NVIDIA RTX 4070', 'GPU 12GB GDDR6X para gaming 4K', 599.99, 10, 'gaming'),
('Auriculares Sony WH-1000XM5', 'Cancelación de ruido inalámbricos', 399.99, 18, 'computacion'),
('Laptop HP Pavilion 15', 'Procesador AMD Ryzen 7, 16GB RAM, 512GB SSD', 799.99, 22, 'portatil'),
('Webcam Logitech C920', 'Full HD 1080p con micrófono estéreo', 69.99, 35, 'computacion'),
('Hub USB 3.0 7 Puertos', 'Concentrador USB alimentado', 29.99, 60, 'computacion'),
('Procesador Intel Core i9-13900K', '24 núcleos, 32 hilos, socket LGA1700', 589.99, 5, 'computacion'),
('Placa Madre ASUS ROG Strix Z790', 'Chipset Intel Z790, DDR5, WiFi 6E', 399.99, 12, 'computacion'),
('Fuente de Poder Corsair 850W', '80+ Gold modular completamente', 149.99, 28, 'computacion'),
('Chromebook Acer Spin 311', '11.6" convertible 2-en-1, Celeron, 4GB RAM', 249.99, 15, 'computacion'),
('Impresora Láser HP Color', 'Impresión a color hasta 22 ppm', 299.99, 8, 'impresoras'),
('Router WiFi 6 TP-Link Archer', 'AX5400 Mbps, 4 antenas', 129.99, 20, 'router'),
('Proyector Epson Home Cinema', 'Full HD 1080p, 3400 lúmenes', 699.99, 6, 'computacion'),
('Laptop Dell XPS 13', 'Portátil ultraligero con procesador Intel Core i7, 16GB RAM, 512GB SSD', 1299.99, 15, 'portatil'),
('PC Gaming CyberPowerPC', 'Escritorio gamer con AMD Ryzen 5 5600X, RTX 3060, 16GB RAM, 1TB SSD', 1199.99, 8, 'muebles'),
('Monitor ASUS 27" 4K', 'Pantalla IPS 4K UHD 60Hz con FreeSync y HDR', 349.99, 25, 'computacion'),
('Teclado Mecánico Razer', 'Teclado gaming RGB con switches ópticos, inalámbrico', 179.99, 30, 'computacion'),
('Mouse Logitech MX Master 3', 'Ratón ergonómico inalámbrico multi-dispositivo', 99.99, 40, 'computacion'),
('SSD Samsung 970 EVO 1TB', 'Unidad de estado sólido NVMe PCIe 4.0', 129.99, 50, 'perifericos'),
('RAM Corsair Vengeance 32GB', 'Kit DDR4 3200MHz (2x16GB) para gaming', 149.99, 20, 'perifericos'),
('Tablet iPad Air 2022', '10.9" con chip M1, 64GB, WiFi + Cellular', 599.99, 12, 'perifericos'),
('Tarjeta Gráfica NVIDIA RTX 4070', 'GPU 12GB GDDR6X para gaming 4K', 599.99, 10, 'componentes'),
('Auriculares Sony WH-1000XM5', 'Cancelación de ruido inalámbricos', 399.99, 18, 'componentes'),
('Laptop HP Pavilion 15', 'Procesador AMD Ryzen 7, 16GB RAM, 512GB SSD', 799.99, 22, 'componentes'),
('Webcam Logitech C920', 'Full HD 1080p con micrófono estéreo', 69.99, 35, 'red'),
('Hub USB 3.0 7 Puertos', 'Concentrador USB alimentado', 29.99, 60, 'red'),
('Procesador Intel Core i9-13900K', '24 núcleos, 32 hilos, socket LGA1700', 589.99, 5, 'red'),
('Placa Madre ASUS ROG Strix Z790', 'Chipset Intel Z790, DDR5, WiFi 6E', 399.99, 12, 'almacenamiento'),
('Fuente de Poder Corsair 850W', '80+ Gold modular completamente', 149.99, 28, 'almacenamiento'),
('Chromebook Acer Spin 311', '11.6" convertible 2-en-1, Celeron, 4GB RAM', 249.99, 15, 'almacenamiento'),
('Impresora Láser HP Color', 'Impresión a color hasta 22 ppm', 299.99, 8, 'audio'),
('Router WiFi 6 TP-Link Archer', 'AX5400 Mbps, 4 antenas', 129.99, 20, 'audio'),
('Proyector Epson Home Cinema', 'Full HD 1080p, 3400 lúmenes', 699.99, 6, 'audio');