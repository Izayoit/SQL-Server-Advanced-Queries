--1

SELECT*FROM DETALLE_PAGO

SELECT P.pasajero_nom, P.pasajero_dni, C.cabina_pago_unico, C.cabina_clase
FROM PASAJERO P
INNER JOIN CABINA C ON P.id_cabina = C.id_cabina
WHERE C.cabina_clase = 'Suite' AND C.cabina_pago_unico >= 3000;
--2
SELECT C.cabina_nom, C.cabina_clase, B.barco_nom
FROM CABINA C
INNER JOIN CRUCERO CR ON C.id_crusero = CR.id_crusero
INNER JOIN BARCO B ON CR.id_barco = B.id_barco
WHERE B.barco_nom = 'Pacific Queen' AND C.cabina_estado = 'Disponible';
--3
SELECT P.pasajero_nom, CR.crucero_nom, CR.crucero_punto_salida
FROM PASAJERO P
INNER JOIN CABINA C ON P.id_cabina = C.id_cabina
INNER JOIN CRUCERO CR ON C.id_crusero = CR.id_crusero
WHERE CR.crucero_punto_salida = 'Callao';
--4
SELECT P.pasajero_nom, DP.pago_unico, DP.comision, DP.fecha_pago
FROM PASAJERO P
INNER JOIN DETALLE_PAGO DP ON P.id_pasajero = DP.id_pasajero
WHERE DP.fecha_pago > '2025-01-20';
--5
SELECT*FROM CRUCERO

SELECT CR.crucero_nom, B.barco_nom, B.barco_mecanica
FROM CRUCERO CR
INNER JOIN BARCO B ON CR.id_barco = B.id_barco
WHERE B.barco_mecanica = 'Hibrido';
--6
SELECT P.pasajero_nom, P.pasajero_grupo, C.cabina_nom
FROM PASAJERO P
INNER JOIN CABINA C ON P.id_cabina = C.id_cabina
WHERE P.pasajero_grupo = 'Grupo A';
--7
SELECT C.cabina_nom, C.cabina_clase, CR.crucero_nom
FROM CABINA C
INNER JOIN CRUCERO CR ON C.id_crusero = CR.id_crusero
WHERE C.cabina_clase = 'Premium' AND C.cabina_estado = 'Disponible';
--8
SELECT B.barco_nom, PA.pais_registrado, B.barco_tonelaje
FROM BARCO B
INNER JOIN PAIS PA ON B.id_pais = PA.id_pais
WHERE PA.pais_registrado = 'Perú';
--9
SELECT D.id_destino, R.duracion_viaje, PU.puerto_nom
FROM RESERVA R
INNER JOIN DESTINO D ON R.id_destino = D.id_destino
INNER JOIN PUERTO PU ON D.id_puerto = PU.id_puerto
WHERE R.duracion_viaje = 12;
--10
SELECT P.pasajero_nom, CR.crucero_nom, CR.crucero_telef
FROM PASAJERO P
INNER JOIN CABINA C ON P.id_cabina = C.id_cabina
INNER JOIN CRUCERO CR ON C.id_crusero = CR.id_crusero
WHERE P.pasajero_nom = 'Juan Pérez';
--11
SELECT P.pasajero_nom, DP.pago_unico, B.barco_nom
FROM PASAJERO P
INNER JOIN DETALLE_PAGO DP ON P.id_pasajero = DP.id_pasajero
INNER JOIN CABINA C ON P.id_cabina = C.id_cabina
INNER JOIN CRUCERO CR ON C.id_crusero = CR.id_crusero
INNER JOIN BARCO B ON CR.id_barco = B.id_barco
WHERE B.barco_nom = 'Andes Star';
--12
SELECT CR.crucero_nom, PU.puerto_nom
FROM CRUCERO CR
INNER JOIN DESTINO D ON CR.id_crusero = D.id_crusero
INNER JOIN PUERTO PU ON D.id_puerto = PU.id_puerto
WHERE PU.puerto_nom = 'Santos';
--13
SELECT P.pasajero_nom, C.cabina_nom, C.cabina_clase
FROM PASAJERO P
INNER JOIN CABINA C ON P.id_cabina = C.id_cabina
WHERE C.cabina_clase = 'Familiar' AND C.cabina_estado = 'Ocupada';
--14
SELECT CR.crucero_nom, B.barco_nom, B.barco_tonelaje
FROM CRUCERO CR
INNER JOIN BARCO B ON CR.id_barco = B.id_barco
WHERE B.barco_tonelaje < 50000;
--15
SELECT C.cabina_nom, C.cabina_capac, CR.crucero_nom
FROM CABINA C
INNER JOIN CRUCERO CR ON C.id_crusero = CR.id_crusero
WHERE C.cabina_capac = 4 AND CR.id_crusero = 1;
--16
SELECT C.cabina_nom, C.cabina_capac, CR.crucero_nom
FROM CABINA C
INNER JOIN CRUCERO CR ON C.id_crusero = CR.id_crusero
WHERE C.cabina_capac = 4 AND CR.id_crusero = 1;
--17
SELECT B.barco_nom, B.barco_telef, PA.pais_registrado
FROM BARCO B
INNER JOIN PAIS PA ON B.id_pais = PA.id_pais
WHERE PA.pais_registrado = 'Brasil';
--18
SELECT P.pasajero_nom, R.numero_puertos, D.id_destino
FROM PASAJERO P
INNER JOIN DETALLE_PAGO DP ON P.id_pasajero = DP.id_pasajero
INNER JOIN RESERVA R ON DP.id_reserva = R.id_reserva
INNER JOIN DESTINO D ON R.id_destino = D.id_destino
WHERE R.numero_puertos > 4;
--19
SELECT P.pasajero_nom, P.pasajero_dni, B.barco_nom
FROM PASAJERO P
INNER JOIN CABINA C ON P.id_cabina = C.id_cabina
INNER JOIN CRUCERO CR ON C.id_crusero = CR.id_crusero
INNER JOIN BARCO B ON CR.id_barco = B.id_barco
WHERE P.pasajero_grupo = 'Grupo B';
--20
SELECT P.pasajero_nom, C.cabina_clase, C.cabina_pago_unico
FROM PASAJERO P
INNER JOIN CABINA C ON P.id_cabina = C.id_cabina
WHERE C.cabina_clase = 'Económica' AND C.cabina_pago_unico< 1000;
