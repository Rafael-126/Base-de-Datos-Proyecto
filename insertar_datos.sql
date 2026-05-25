INSERT INTO Staff (staff_name, phone, email) VALUES
('Juan Pérez', '6621234567', 'juan@tintoreria.com'),
('María López', '6629876543', 'maria@tintoreria.com'),
('Carlos Ruiz', '6625556789', 'carlos@tintoreria.com');

INSERT INTO Customers (customer_name, phone, email, address) VALUES
('Roberto García', '6621111111', 'roberto@gmail.com', 'Calle Reforma 123'),
('Ana Martínez', '6622222222', 'ana@gmail.com', 'Blvd. Morelos 456'),
('Luis Hernández', '6623333333', 'luis@gmail.com', 'Av. Sonora 789'),
('Sofia Torres', '6624444444', 'sofia@gmail.com', 'Calle Juárez 321'),
('Pedro Ramírez', '6625555555', 'pedro@gmail.com', 'Av. Universidad 654');

INSERT INTO Ref_Garment_Types (garment_type_description, days_to_clean) VALUES
('Camisa', 1),
('Traje', 3),
('Vestido', 2),
('Abrigo', 4),
('Pantalón', 1),
('Corbata', 1);

INSERT INTO Ref_Repair_Types (repair_type_description, standard_price) VALUES
('Botón', 50.00),
('Dobladillo', 80.00),
('Cierre', 120.00),
('Costura', 90.00),
('Ensanche', 150.00);

INSERT INTO Ref_Complaint_Types (complaint_type_description) VALUES
('No limpiaron correctamente'),
('No estaba listo a tiempo'),
('Prenda dañada'),
('Cobro incorrecto'),
('Prenda perdida');

INSERT INTO Garments (customer_id, garment_type_code, staff_id, cost, brought_in_date, expected_return_date, notes_or_special_reqmts) VALUES
(1, 2, 1, 250.00, '2026-05-01', '2026-05-04', 'Mancha en la solapa'),
(2, 1, 2, 80.00, '2026-05-02', '2026-05-03', NULL),
(3, 3, 1, 150.00, '2026-05-03', '2026-05-05', 'Tela delicada'),
(4, 4, 3, 300.00, '2026-05-04', '2026-05-08', NULL),
(5, 5, 2, 70.00, '2026-05-05', '2026-05-06', NULL),
(1, 1, 3, 80.00, '2026-05-06', '2026-05-07', NULL);

INSERT INTO Repairs (garment_id, repair_type_code, repair_cost, repair_details) VALUES
(1, 1, 50.00, 'Botón del saco'),
(3, 2, 80.00, 'Dobladillo del vestido'),
(4, 3, 120.00, 'Cierre del abrigo');

INSERT INTO Stains (garment_id, stain_details) VALUES
(1, 'Mancha de café en solapa'),
(3, 'Mancha de vino en falda'),
(5, 'Mancha de grasa en rodilla');

INSERT INTO Complaints (complaint_type_code, customer_id, garment_id, complaint_details) VALUES
(1, 2, 2, 'La camisa sigue sucia'),
(3, 3, 3, 'El vestido tiene un pequeño rasgón nuevo'),
(2, 5, 5, 'El pantalón no estaba listo en la fecha prometida');