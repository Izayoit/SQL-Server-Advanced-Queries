
SELECT*FROM PAIS
INSERT INTO PAIS (pais_registrado) VALUES ('Perú');
INSERT INTO PAIS (pais_registrado) VALUES ('Chile');
INSERT INTO PAIS (pais_registrado) VALUES ('Brasil');
INSERT INTO PAIS (pais_registrado) VALUES ('Argentina');
INSERT INTO PAIS (pais_registrado) VALUES ('Colombia');

SELECT*FROM PUERTO
INSERT INTO PUERTO (puerto_nom, puerto_telef) VALUES ('Callao', '014567890');
INSERT INTO PUERTO (puerto_nom, puerto_telef) VALUES ('Valparaiso', '022345678');
INSERT INTO PUERTO (puerto_nom, puerto_telef) VALUES ('Santos', '033456789');
INSERT INTO PUERTO (puerto_nom, puerto_telef) VALUES ('Buenos Aires', '044567890');
INSERT INTO PUERTO (puerto_nom, puerto_telef) VALUES ('Cartagena', '055678901');

SELECT*FROM BARCO
INSERT INTO BARCO (barco_nom, barco_capacidad, barco_tonelaje, barco_mecanica, barco_estado, id_pais, barco_telef)
VALUES ('Pacific Queen', 2000, 50000, 'Diesel', 'Activo', 1, '900111222');
INSERT INTO BARCO (barco_nom, barco_capacidad, barco_tonelaje, barco_mecanica, barco_estado, id_pais, barco_telef)
VALUES ('Andes Star', 1800, 48000, 'Diesel', 'Activo', 2, '900222333');
INSERT INTO BARCO (barco_nom, barco_capacidad, barco_tonelaje, barco_mecanica, barco_estado, id_pais, barco_telef)
VALUES ('Amazonas Sea', 2200, 52000, 'Hibrido', 'Activo', 3, '900333444');

SELECT*FROM CRUCERO
INSERT INTO CRUCERO (crucero_nom, crucero_punto_salida, crusero_dias_reserva, crusero_fecha_salida, crusero_fecha_entrega, id_barco, crucero_telef)
VALUES ('Caribe Azul', 'Callao', 10, '2025-01-15', '2025-01-25', 1, '911111111');
INSERT INTO CRUCERO (crucero_nom, crucero_punto_salida, crusero_dias_reserva, crusero_fecha_salida, crusero_fecha_entrega, id_barco, crucero_telef)
VALUES ('Ruta del Pacífico', 'Valparaiso', 12, '2025-02-01', '2025-02-13', 2, '922222222');
INSERT INTO CRUCERO ( crucero_nom,  crucero_punto_salida,  crusero_dias_reserva,  crusero_fecha_salida,  crusero_fecha_entrega,  id_barco,  crucero_telef)
VALUES ('Aventura Amazónica',  'Santos',  15,  '2025-03-10',  '2025-03-25',  3,  '933333333'
);

SELECT*FROM DESTINO
INSERT INTO DESTINO (id_puerto, id_crusero) VALUES (1, 1);
INSERT INTO DESTINO (id_puerto, id_crusero) VALUES (2, 2);
INSERT INTO DESTINO (id_puerto, id_crusero) VALUES (3, 1);

SELECT*FROM RESERVA
INSERT INTO RESERVA (duracion_viaje, numero_puertos, id_destino)
VALUES (10, 4, 1);
INSERT INTO RESERVA (duracion_viaje, numero_puertos, id_destino)
VALUES (12, 5, 2);

SELECT*FROM CABINA
INSERT INTO CABINA (cabina_nom, cabina_capac, cabina_clase, cabina_estado, cabina_pago_unico, id_crusero)
VALUES ('C101', 2, 'Económica', 'Disponible', 800, 1);

INSERT INTO CABINA (cabina_nom, cabina_capac, cabina_clase, cabina_estado, cabina_pago_unico, id_crusero)
VALUES ('C102', 4, 'Familiar', 'Disponible', 1200, 1);
INSERT INTO CABINA (cabina_nom, cabina_capac, cabina_clase, cabina_estado, cabina_pago_unico, id_crusero)
VALUES ('C201', 2, 'Premium', 'Ocupada', 2000, 2);
INSERT INTO CABINA (cabina_nom, cabina_capac, cabina_clase, cabina_estado, cabina_pago_unico, id_crusero) VALUES 
('C103', 2, 'Económica', 'Disponible', 800, 1),
('C104', 2, 'Económica', 'Ocupada', 800, 1),
('C105', 4, 'Familiar', 'Disponible', 1200, 1),
('C106', 4, 'Familiar', 'Ocupada', 1200, 1),
('C107', 2, 'Premium', 'Disponible', 1800, 1),
('C108', 2, 'Premium', 'Disponible', 1800, 1),
('C109', 1, 'Individual', 'Disponible', 600, 1),
('C110', 1, 'Individual', 'Ocupada', 600, 1),
('C202', 2, 'Premium', 'Disponible', 2000, 2),
('C203', 2, 'Premium', 'Ocupada', 2000, 2),
('C204', 4, 'Familiar', 'Disponible', 1500, 2),
('C205', 4, 'Familiar', 'Disponible', 1500, 2),
('C206', 2, 'Económica', 'Disponible', 900, 2),
('C207', 2, 'Económica', 'Ocupada', 900, 2),
('C208', 1, 'Individual', 'Disponible', 700, 2),
('C209', 2, 'Suite', 'Disponible', 3500, 2),
('C210', 2, 'Suite', 'Ocupada', 3500, 2),
('C111', 2, 'Económica', 'Disponible', 800, 1),
('C112', 2, 'Económica', 'Disponible', 800, 1),
('C113', 4, 'Familiar', 'Disponible', 1200, 1),
('C114', 4, 'Familiar', 'Ocupada', 1200, 1),
('C115', 2, 'Premium', 'Disponible', 1800, 1),
('C116', 2, 'Premium', 'Disponible', 1800, 1),
('C117', 2, 'Suite', 'Disponible', 3000, 1),
('C118', 2, 'Suite', 'Ocupada', 3000, 1),
('C119', 1, 'Individual', 'Disponible', 600, 1),
('C120', 1, 'Individual', 'Disponible', 600, 1),
('C211', 2, 'Económica', 'Disponible', 900, 2),
('C212', 2, 'Económica', 'Disponible', 900, 2),
('C213', 4, 'Familiar', 'Disponible', 1500, 2),
('C214', 4, 'Familiar', 'Ocupada', 1500, 2),
('C215', 2, 'Premium', 'Disponible', 2000, 2),
('C216', 2, 'Premium', 'Ocupada', 2000, 2),
('C217', 2, 'Suite', 'Disponible', 3500, 2),
('C218', 2, 'Suite', 'Disponible', 3500, 2),
('C219', 1, 'Individual', 'Disponible', 700, 2),
('C220', 1, 'Individual', 'Ocupada', 700, 2),
('C121', 2, 'Económica', 'Disponible', 800, 1),
('C122', 2, 'Económica', 'Ocupada', 800, 1),
('C123', 4, 'Familiar', 'Disponible', 1200, 1),
('C124', 4, 'Familiar', 'Disponible', 1200, 1),
('C125', 2, 'Premium', 'Disponible', 1800, 1),
('C126', 2, 'Premium', 'Ocupada', 1800, 1),
('C127', 2, 'Suite', 'Disponible', 3000, 1),
('C128', 2, 'Suite', 'Disponible', 3000, 1),
('C129', 1, 'Individual', 'Disponible', 600, 1),
('C130', 1, 'Individual', 'Ocupada', 600, 1),
('C221', 2, 'Económica', 'Disponible', 900, 2),
('C222', 2, 'Económica', 'Disponible', 900, 2),
('C223', 4, 'Familiar', 'Disponible', 1500, 2),
('C224', 4, 'Familiar', 'Ocupada', 1500, 2),
('C225', 2, 'Premium', 'Disponible', 2000, 2),
('C226', 2, 'Premium', 'Disponible', 2000, 2),
('C227', 2, 'Suite', 'Disponible', 3500, 2),
('C228', 2, 'Suite', 'Ocupada', 3500, 2),
('C229', 1, 'Individual', 'Disponible', 700, 2),
('C230', 1, 'Individual', 'Disponible', 700, 2),
('C131', 2, 'Económica', 'Disponible', 800, 1),
('C132', 2, 'Económica', 'Disponible', 800, 1),
('C133', 4, 'Familiar', 'Disponible', 1200, 1),
('C134', 4, 'Familiar', 'Ocupada', 1200, 1),
('C135', 2, 'Premium', 'Disponible', 1800, 1),
('C136', 2, 'Premium', 'Disponible', 1800, 1),
('C137', 2, 'Suite', 'Disponible', 3000, 1),
('C138', 2, 'Suite', 'Ocupada', 3000, 1),
('C139', 1, 'Individual', 'Disponible', 600, 1),
('C140', 1, 'Individual', 'Disponible', 600, 1),
('C231', 2, 'Económica', 'Disponible', 900, 2),
('C232', 2, 'Económica', 'Ocupada', 900, 2),
('C233', 4, 'Familiar', 'Disponible', 1500, 2),
('C234', 4, 'Familiar', 'Disponible', 1500, 2),
('C235', 2, 'Premium', 'Disponible', 2000, 2),
('C236', 2, 'Premium', 'Ocupada', 2000, 2);
INSERT INTO CABINA (cabina_nom, cabina_capac, cabina_clase, cabina_estado, cabina_pago_unico, id_crusero) VALUES 
('C237', 2, 'Económica', 'Disponible', 900, 2),
('C238', 2, 'Económica', 'Disponible', 900, 2),
('C239', 4, 'Familiar', 'Ocupada', 1500, 2),
('C240', 4, 'Familiar', 'Disponible', 1500, 2),
('C141', 2, 'Premium', 'Disponible', 1800, 1),
('C142', 2, 'Premium', 'Ocupada', 1800, 1),
('C143', 2, 'Suite', 'Disponible', 3000, 1),
('C144', 2, 'Suite', 'Disponible', 3000, 1),
('C145', 1, 'Individual', 'Disponible', 600, 1),
('C146', 1, 'Individual', 'Ocupada', 600, 1),
('C241', 2, 'Económica', 'Disponible', 900, 2),
('C242', 2, 'Económica', 'Disponible', 900, 2),
('C243', 4, 'Familiar', 'Disponible', 1500, 2),
('C244', 4, 'Familiar', 'Ocupada', 1500, 2),
('C245', 2, 'Premium', 'Disponible', 2000, 2),
('C246', 2, 'Premium', 'Disponible', 2000, 2),
('C247', 2, 'Suite', 'Disponible', 3500, 2),
('C248', 2, 'Suite', 'Ocupada', 3500, 2),
('C249', 1, 'Individual', 'Disponible', 700, 2),
('C250', 1, 'Individual', 'Disponible', 700, 2),
('C147', 2, 'Económica', 'Disponible', 800, 1),
('C148', 2, 'Económica', 'Disponible', 800, 1),
('C149', 4, 'Familiar', 'Disponible', 1200, 1),
('C150', 4, 'Familiar', 'Disponible', 1200, 1),
('C151', 2, 'Premium', 'Ocupada', 1800, 1);

SELECT*FROM PASAJERO
INSERT INTO PASAJERO (pasajero_nom, pasajero_dni, id_cabina, cantidad_pasajeros, pasajero_estado, pasajero_grupo)
VALUES ('Juan Pérez', '74561234', 1, 2, 1, 'Grupo A');
INSERT INTO PASAJERO (pasajero_nom, pasajero_dni, id_cabina, cantidad_pasajeros, pasajero_estado, pasajero_grupo)
VALUES ('Ana Torres', '78451236', 2, 4, 1, 'Grupo B');
INSERT INTO PASAJERO (pasajero_nom, pasajero_dni, id_cabina, cantidad_pasajeros, pasajero_estado, pasajero_grupo) VALUES 
('Carlos Mendoza', '12345678', 3, 2, 1, 'Grupo C'),
('Elena Rivas', '23456789', 4, 2, 1, 'Grupo C'),
('Ricardo Solis', '34567890', 5, 4, 1, 'Grupo D'),
('Sonia Vaca', '45678901', 6, 4, 1, 'Grupo D'),
('Marcos Peña', '56789012', 7, 2, 1, 'Grupo E'),
('Lucía Fernán', '67890123', 8, 2, 1, 'Grupo E'),
('Jorge Luna', '78901234', 9, 1, 1, 'Grupo F'),
('Rosa Meza', '89012345', 10, 1, 1, 'Grupo F'),
('Luis Rojas', '90123456', 11, 2, 1, 'Grupo G'),
('Marta Paz', '01234567', 12, 2, 1, 'Grupo G'),
('Pedro Soria', '11223344', 13, 4, 1, 'Grupo H'),
('Julia Vera', '22334455', 14, 4, 1, 'Grupo H'),
('Hugo Mora', '33445566', 15, 2, 1, 'Grupo I'),
('Sara Gil', '44556677', 16, 2, 1, 'Grupo I'),
('Raúl Diaz', '55667788', 17, 1, 1, 'Grupo J'),
('Inés Ríos', '66778899', 18, 2, 1, 'Grupo K'),
('Oscar Polo', '77889900', 19, 2, 1, 'Grupo K'),
('Diana Soto', '88990011', 20, 2, 1, 'Grupo L'),
('Felipe Oro', '99001122', 21, 2, 1, 'Grupo L'),
('Gloria Luz', '10101010', 22, 4, 1, 'Grupo M'),
('Diego Arce', '20202020', 23, 4, 1, 'Grupo M'),
('Nora Ruiz', '30303030', 24, 2, 1, 'Grupo N'),
('Mateo Vigil', '40404040', 25, 2, 1, 'Grupo N'),
('Clara Alba', '50505050', 26, 2, 1, 'Grupo O'),
('Bruno Caro', '60606060', 27, 2, 1, 'Grupo O'),
('Eva Duarte', '70707070', 28, 1, 1, 'Grupo P'),
('Iván Jara', '80808080', 29, 1, 1, 'Grupo P'),
('Lola Cruz', '90909090', 30, 2, 1, 'Grupo Q'),
('Saúl Vega', '12121212', 31, 2, 1, 'Grupo Q'),
('Olga Lima', '23232323', 32, 4, 1, 'Grupo R'),
('Paco Gato', '34343434', 33, 4, 1, 'Grupo R'),
('Iris Solo', '45454545', 34, 2, 1, 'Grupo S'),
('Mario Rey', '56565656', 35, 2, 1, 'Grupo S'),
('Tania Mar', '67676767', 36, 2, 1, 'Grupo T'),
('Gael Villa', '78787878', 37, 2, 1, 'Grupo T'),
('Rita Lobo', '89898989', 38, 1, 1, 'Grupo U'),
('Enzo Dino', '91919191', 39, 1, 1, 'Grupo U'),
('Nadia Sol', '02020202', 40, 2, 1, 'Grupo V'),
('Leo Pardo', '31313131', 41, 2, 1, 'Grupo V'),
('Ariel Paz', '42424242', 42, 4, 1, 'Grupo W'),
('Ruth Roca', '53535353', 43, 4, 1, 'Grupo W'),
('Joel Masa', '64646464', 44, 2, 1, 'Grupo X'),
('Kira Mora', '75757575', 45, 2, 1, 'Grupo X'),
('Dante Gil', '86868686', 46, 2, 1, 'Grupo Y'),
('Vera Pino', '97979797', 47, 2, 1, 'Grupo Y'),
('Aldo Rizo', '08080808', 48, 1, 1, 'Grupo Z'),
('Berta Saa', '19191919', 49, 1, 1, 'Grupo Z'),
('Ciro Real', '25252525', 50, 2, 1, 'Grupo AA'),
('Dora Inés', '36363636', 51, 2, 1, 'Grupo AA'),
('Erick Von', '47474747', 52, 4, 1, 'Grupo BB'),
('Fanny Uy', '58585858', 53, 4, 1, 'Grupo BB'),
('Guido Re', '69696969', 54, 2, 1, 'Grupo CC'),
('Hilda Fe', '71717171', 55, 2, 1, 'Grupo CC'),
('Igor San', '82828282', 56, 2, 1, 'Grupo DD'),
('Jade Oro', '93939393', 57, 2, 1, 'Grupo DD'),
('Kurt Cob', '04040404', 58, 1, 1, 'Grupo EE'),
('Leda Mar', '15151515', 59, 1, 1, 'Grupo EE'),
('Milo Jey', '26262626', 60, 2, 1, 'Grupo FF'),
('Nora Liz', '37373737', 61, 2, 1, 'Grupo FF'),
('Omar Kay', '48484848', 62, 4, 1, 'Grupo GG'),
('Pia Ross', '59595959', 63, 4, 1, 'Grupo GG'),
('Quino Te', '60606011', 64, 2, 1, 'Grupo HH'),
('Roxana P', '71717122', 65, 2, 1, 'Grupo HH'),
('Santi Go', '82828233', 66, 2, 1, 'Grupo II'),
('Tomasa F', '93939344', 67, 2, 1, 'Grupo II'),
('Ursula G', '04040455', 68, 1, 1, 'Grupo JJ'),
('Vidal Hu', '15151566', 69, 1, 1, 'Grupo JJ'),
('Wendy Lo', '26262677', 70, 2, 1, 'Grupo KK'),
('Xavi Tor', '37373788', 71, 2, 1, 'Grupo KK'),
('Yara Mil', '48484899', 72, 4, 1, 'Grupo LL'),
('Zac Arias', '59595900', 73, 4, 1, 'Grupo LL'),
('Abel Mon', '12121234', 74, 2, 1, 'Grupo MM'),
('Bella Su', '23232345', 75, 2, 1, 'Grupo MM');
INSERT INTO PASAJERO (pasajero_nom, pasajero_dni, id_cabina, cantidad_pasajeros, pasajero_estado, pasajero_grupo) VALUES 
('Adolfo Ruiz', '10203040', 76, 2, 1, 'Grupo MM'),
('Beatriz Gil', '20304050', 77, 4, 1, 'Grupo NN'),
('Claudio Paz', '30405060', 78, 2, 1, 'Grupo NN'),
('Doris Vega', '40506070', 79, 2, 1, 'Grupo OO'),
('Emilio Sol', '50607080', 80, 4, 1, 'Grupo OO'),
('Fabiola Luz', '60708090', 81, 4, 1, 'Grupo PP'),
('Germán Rey', '70809001', 82, 2, 1, 'Grupo PP'),
('Hanna Mar', '80900112', 83, 2, 1, 'Grupo QQ'),
('Isaac Polo', '90011223', 84, 1, 1, 'Grupo QQ'),
('Jenifer Uy', '01122334', 85, 1, 1, 'Grupo RR'),
('Kevin Sosa', '12233445', 86, 2, 1, 'Grupo RR'),
('Laura Peña', '23344556', 87, 2, 1, 'Grupo SS'),
('Mario Luna', '34455667', 88, 4, 1, 'Grupo SS'),
('Natalia Re', '45566778', 89, 4, 1, 'Grupo TT'),
('Orlando Fe', '56677889', 90, 2, 1, 'Grupo TT'),
('Patricia Ol', '66778890', 91, 2, 1, 'Grupo UU'),
('Quentin Jo', '77889901', 92, 1, 1, 'Grupo UU'),
('Ramiro Al', '88990012', 93, 2, 1, 'Grupo VV'),
('Sabrina Co', '99001123', 94, 2, 1, 'Grupo VV'),
('Tadeo Mi', '10111213', 95, 2, 1, 'Grupo WW'),
('Ulises Bo', '21222324', 96, 2, 1, 'Grupo WW'),
('Valeria Za', '32333435', 97, 4, 1, 'Grupo XX'),
('Walter Ne', '43444546', 98, 4, 1, 'Grupo XX'),
('Ximena Lu', '54555657', 99, 2, 1, 'Grupo YY'),
('Yahir Mo', '65666768', 100, 2, 1, 'Grupo YY');

SELECT*FROM DETALLE_PAGO
INSERT INTO DETALLE_PAGO (id_pasajero, id_reserva, pago_unico, fecha_pago, comision)
VALUES (2, 2, 2200, '2025-01-10', 200);
INSERT INTO DETALLE_PAGO (id_pasajero, id_reserva, pago_unico, fecha_pago, comision)
VALUES (3, 1, 1500, '2025-01-05', 150)
INSERT INTO DETALLE_PAGO (id_pasajero, id_reserva, pago_unico, fecha_pago, comision) VALUES 
(4, 2, 2200, '2025-01-06', 220),
(5, 1, 1800, '2025-01-06', 180),
(6, 2, 2500, '2025-01-07', 250),
(7, 1, 1200, '2025-01-07', 120),
(8, 2, 1200, '2025-01-08', 120),
(9, 1, 3000, '2025-01-08', 300),
(10, 2, 3000, '2025-01-09', 300),
(11, 1, 900, '2025-01-09', 90),
(12, 2, 900, '2025-01-10', 90),
(13, 1, 1500, '2025-01-10', 150),
(14, 2, 1500, '2025-01-11', 150),
(15, 1, 2000, '2025-01-11', 200),
(16, 2, 2000, '2025-01-12', 200),
(17, 1, 3500, '2025-01-12', 350),
(18, 2, 3500, '2025-01-13', 350),
(19, 1, 800, '2025-01-13', 80),
(20, 2, 800, '2025-01-14', 80),
(21, 1, 1200, '2025-01-14', 120),
(22, 2, 1200, '2025-01-15', 120),
(23, 1, 1800, '2025-01-15', 180),
(24, 2, 1800, '2025-01-16', 180),
(25, 1, 3000, '2025-01-16', 300),
(26, 2, 3000, '2025-01-17', 300),
(27, 1, 600, '2025-01-17', 60),
(28, 2, 600, '2025-01-18', 60),
(29, 1, 900, '2025-01-18', 90),
(30, 2, 900, '2025-01-19', 90),
(31, 1, 1500, '2025-01-19', 150),
(32, 2, 1500, '2025-01-20', 150),
(33, 1, 2000, '2025-01-20', 200),
(34, 2, 2000, '2025-01-21', 200),
(35, 1, 3500, '2025-01-21', 350),
(36, 2, 3500, '2025-01-22', 350),
(37, 1, 700, '2025-01-22', 70),
(38, 2, 700, '2025-01-23', 70),
(39, 1, 800, '2025-01-23', 80),
(40, 2, 800, '2025-01-24', 80),
(41, 1, 1200, '2025-01-24', 120),
(42, 2, 1200, '2025-01-25', 120),
(43, 1, 1800, '2025-01-25', 180),
(44, 2, 1800, '2025-01-26', 180),
(45, 1, 3000, '2025-01-26', 300),
(46, 2, 3000, '2025-01-27', 300),
(47, 1, 600, '2025-01-27', 60),
(48, 2, 600, '2025-01-28', 60),
(49, 1, 900, '2025-01-28', 90),
(50, 2, 900, '2025-01-29', 90),
(51, 1, 1500, '2025-01-29', 150),
(52, 2, 1500, '2025-01-30', 150),
(53, 1, 2000, '2025-01-30', 200),
(54, 2, 2000, '2025-01-31', 200),
(55, 1, 3500, '2025-01-31', 350),
(56, 2, 3500, '2025-01-05', 350),
(57, 1, 700, '2025-01-06', 70),
(58, 2, 700, '2025-01-07', 70),
(59, 1, 800, '2025-01-08', 80),
(60, 2, 800, '2025-01-09', 80),
(61, 1, 1200, '2025-01-10', 120),
(62, 2, 1200, '2025-01-11', 120),
(63, 1, 1800, '2025-01-12', 180),
(64, 2, 1800, '2025-01-13', 180),
(65, 1, 3000, '2025-01-14', 300),
(66, 2, 3000, '2025-01-15', 300),
(67, 1, 600, '2025-01-16', 60),
(68, 2, 600, '2025-01-17', 60),
(69, 1, 900, '2025-01-18', 90),
(70, 2, 900, '2025-01-19', 90),
(71, 1, 1500, '2025-01-20', 150),
(72, 2, 1500, '2025-01-21', 150),
(73, 1, 2000, '2025-01-22', 200),
(74, 2, 2000, '2025-01-23', 200),
(75, 1, 2000, '2025-01-24', 200)



