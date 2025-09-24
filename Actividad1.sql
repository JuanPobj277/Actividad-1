USE AkirasBoutiques;
GO
CREATE TABLE Sucursales (
    idSucursal INT PRIMARY KEY,
    nombreSucursal VARCHAR(100) NOT NULL,
    encargado VARCHAR(100) NOT NULL,
    direccion VARCHAR(150) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    ciudad VARCHAR(50) NOT NULL,
    estado VARCHAR(50) NOT NULL
);

INSERT INTO Sucursales (idSucursal, nombreSucursal, encargado, direccion, telefono, ciudad, estado)
VALUES
(1, 'Akira’s Boutique: Las Mercedes', 'Sonia Alejandra Fernández Moreno', 'Calle Roble #507 Fracc. Las Mercedes', '4447831225', 'San Luis Potosí', 'San Luis Potosí'),
(2, 'Akira’s Boutique: Obraje', 'Fernando Calderón Ayala', 'Calle Dr. Jesús Díaz de León #438 col. Obraje', '4493780921', 'Aguascalientes', 'Aguascalientes'),
(3, 'Akira’s Boutique: Galerías Mazatlán', 'Daniela Fernanda Díaz Ordaz', 'Av. de la Marina #6204, Marina, local 35', '6692932059', 'Mazatlán', 'Sinaloa'),
(4, 'Akira’s Boutique: Zapopan', 'Mario Alberto Jiménez Salcido', 'Av. Manuel J. Clouthier 525 col. Benito Juárez', '3337841230', 'Zapopan', 'Jalisco'),
(5, 'Akira´s Boutique: Melchor', 'Yesenia Guadalupe Campos Rojo', 'Av. Melchor Ocampo #2528 Zona Centro', '6143906721', 'Chihuahua', 'Chihuahua'),
(6, 'Akira’s Boutique: Constitución', 'Tamara Alejandra Bernal Ramos', 'Calle Constitución #106 Zona Centro', '6181962954', 'Durango', 'Durango'),
(7, 'Akira’s Boutique: Centro', 'Samuel Enrique Barrios Enciso', 'Av. Hidalgo #338 Zacatecas Centro', '4929301250', 'Zacatecas', 'Zacatecas');
-- Crear tabla Empleados
CREATE TABLE Empleados (
    idEmpleado INT PRIMARY KEY IDENTITY(1,1),
    nombreEmpleado VARCHAR(100) NOT NULL,
    direccion VARCHAR(150) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    edad INT NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    contrasena VARCHAR(100) NOT NULL,
    idSucursal INT NOT NULL,
    FOREIGN KEY (idSucursal) REFERENCES Sucursales(idSucursal)
);

-- SUCURSAL 1: Las Mercedes
INSERT INTO Empleados (nombreEmpleado, direccion, telefono, edad, correo, contrasena, idSucursal)
VALUES
('Juan Morales', 'Calle Jalisco #10', '4441111001', 28, 'juan.morales.s1@akira.com', '1234567', 1),
('Laura Melendez', 'Calle Cedro #22', '4441111002', 35, 'Laura.Melendez.s1@akira.com', 'clave127', 1),
('Carlos Martínez', 'Av. Roble #21', '4441111003', 26, 'carlos.mtz.s1@akira.com', 'clave125', 1),
('Ana Torres', 'Fracc. Las Mercedes #12', '4441111004', 30, 'ana.torres.s1@akira.com', 'clave134', 1),
('Luis Hernández', 'Col. Las Mercedes #20', '4441111005', 29, 'luis.hernandez.s1@akira.com', 'clave133', 1);

-- SUCURSAL 2: Obraje
INSERT INTO Empleados (nombreEmpleado, direccion, telefono, edad, correo, contrasena, idSucursal)
VALUES
('Fernanda Ruiz', 'Calle Obraje #21', '4492222001', 33, 'fernanda.ruiz.s2@akira.com', 'clave12', 2),
('Miguel Castro', 'Col. Obraje #5', '4492222002', 27, 'miguel.castro.s2@akira.com', 'clave13', 2),
('Laura Gómez', 'Av. Obraje #6', '4492222003', 25, 'laura.gomez.s2@akira.com', 'clave23', 2),
('Andrés Silva', 'Calle Díaz de León #10', '4492222004', 31, 'andres.silva.s2@akira.com', 'clave1234', 2),
('Patricia Ortega', 'Fracc. Obraje #2', '4492222005', 32, 'patricia.ortega.s2@akira.com', 'clave1235', 2);

-- SUCURSAL 3: Galerías Mazatlán
INSERT INTO Empleados (nombreEmpleado, direccion, telefono, edad, correo, contrasena, idSucursal)
VALUES
('Daniel Morales', 'Av. Marina #100', '6693333001', 29, 'daniel.morales.s3@akira.com', 'clave123', 3),
('Sofía Jiménez', 'Col. Marina #1', '6693333002', 24, 'sofia.jimenez.s3@akira.com', 'clave123', 3),
('Rebeca De La Rosa', 'Av. del Mar #50', '6693333003', 34, 'rebeca.dela.rosa.s3@akira.com', 'clave123', 3),
('Gabriela Torres', 'Fracc. Marina Azul #23', '6693333004', 28, 'gabriela.torres.s3@akira.com', 'clave123', 3),
('José Ramírez', 'Col. Marina Verde #30', '6693333005', 30, 'jose.ramirez.s3@akira.com', 'clave123', 3);

-- SUCURSAL 4: Zapopan
INSERT INTO Empleados (nombreEmpleado, direccion, telefono, edad, correo, contrasena, idSucursal)
VALUES
('Paola Sánchez', 'Av. Clouthier #100', '3334444001', 26, 'paola.sanchez.s4@akira.com', 'clave123', 4),
('Jorge Castillo', 'Col. Benito Juárez #45', '3334444002', 31, 'jorge.castillo.s4@akira.com', 'clave123', 4),
('Lucía Navarro', 'Av. Zapopan #90', '3334444003', 29, 'lucia.navarro.s4@akira.com', 'clave123', 4),
('Raúl Mendoza', 'Fracc. Juárez #14', '3334444004', 27, 'raul.mendoza.s4@akira.com', 'clave123', 4),
('Carolina Ríos', 'Col. Centro Zapopan #18', '3334444005', 33, 'carolina.rios.s4@akira.com', 'clave123', 4);

-- SUCURSAL 5: Melchor
INSERT INTO Empleados (nombreEmpleado, direccion, telefono, edad, correo, contrasena, idSucursal)
VALUES
('Adrián Flores', 'Av. Melchor #205', '6145555001', 25, 'adrian.flores.s5@akira.com', 'clave123', 5),
('Miriam Chavez', 'Col. Centro #55', '6145555002', 32, 'miriam.chavez.s5@akira.com', 'clave123', 5),
('Francisco López', 'Calle Ocampo #40', '6145555003', 28, 'francisco.lopez.s5@akira.com', 'clave123', 5),
('Valeria Ramos', 'Zona Centro #33', '6145555004', 27, 'valeria.ramos.s5@akira.com', 'clave123', 5),
('Hugo Delgado', 'Col. Melchor #19', '6145555005', 30, 'hugo.delgado.s5@akira.com', 'clave123', 5);

-- SUCURSAL 6: Constitución
INSERT INTO Empleados (nombreEmpleado, direccion, telefono, edad, correo, contrasena, idSucursal)
VALUES
('Natalia Pérez', 'Calle Constitución #17', '6186666001', 29, 'natalia.perez.s6@akira.com', 'clave123', 6),
('Diego Chávez', 'Zona Centro #55', '6186666002', 26, 'diego.chavez.s6@akira.com', 'clave123', 6),
('Liliana Soto', 'Col. Constitución #51', '6186666003', 34, 'liliana.soto.s6@akira.com', 'clave123', 6),
('Rodrigo Aguilar', 'Av. Centro #10', '6186666004', 31, 'rodrigo.aguilar.s6@akira.com', 'clave123', 6),
('Fabiola Medina', 'Fracc. Constitución #6', '6186666005', 27, 'fabiola.medina.s6@akira.com', 'clave123', 6);

-- SUCURSAL 7: Centro (Zacatecas)
INSERT INTO Empleados (nombreEmpleado, direccion, telefono, edad, correo, contrasena, idSucursal)
VALUES
('Mauricio Vargas', 'Av. Hidalgo #124', '4927777001', 28, 'mauricio.vargas.s7@akira.com', 'clave123', 7),
('Claudia Reyes', 'Col. Centro #8', '4927777002', 30, 'claudia.reyes.s7@akira.com', 'clave123', 7),
('Esteban Cruz', 'Zona Centro #150', '4927777003', 33, 'esteban.cruz.s7@akira.com', 'clave123', 7),
('Verónica Díaz', 'Calle Hidalgo #608', '4927777004', 26, 'veronica.diaz.s7@akira.com', 'clave123', 7),
('Alejandro Moreno', 'Fracc. Centro #20', '4927777005', 29, 'alejandro.moreno.s7@akira.com', 'clave123', 7);
