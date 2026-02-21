

--1. Mostar cantidad de productos vendidos (número de botellas)por tipo de producto, en los meses de verano(enero-marzo)de todos los años.

   --Año |Tipo Producto  | Cantidad Productos
   ----------------------------------------------------------
   --WHERE
 SELECT YEAR(VE.fecha) AS Año, TI.descTipo AS [Tipo Producto], SUM(DE.cantidad) AS [Cantidad Productos]
FROM Venta VE, Venta_Detalle DE, Producto PR, TipoEnvase TI
WHERE VE.venta_id=DE.venta_id
AND DE.produc_id=PR.produc_id
AND PR.tipo_id=TI.tipo_id
AND MONTH(VE.fecha) BETWEEN 1 AND 3
GROUP BY YEAR(VE.fecha), TI.descTipo
ORDER BY Año ASC, [Tipo Producto] ASC
--JOIN
SELECT YEAR(VE.fecha) AS Año, TI.descTipo AS [Tipo Producto], SUM(DE.cantidad) AS [Cantidad Productos]
FROM Venta VE
INNER JOIN Venta_Detalle DE ON VE.venta_id=DE.venta_id
INNER JOIN Producto PR ON DE.produc_id=PR.produc_id
INNER JOIN TipoEnvase TI ON PR.tipo_id=TI.tipo_id
WHERE MONTH(VE.fecha) IN (1, 2, 3)
GROUP BY YEAR(VE.fecha), TI.descTipo
ORDER BY Año ASC, [Tipo Producto] ASC;


--3. Distribuidoras que compraron en el año 2006 y a que provincia pertenecen
--WHERE
SELECT DISTINCT DI.nombre AS Distribuidora, PRV.nombre AS Provincia
FROM Distribuidora DI, Venta VE, Provincia PRV
WHERE DI.distribuidora_id=VE.distribuidora_id
AND DI.provincia_id=PRV.provincia_id
AND YEAR(VE.fecha)=2006
ORDER BY Distribuidora ASC
--JOIN
SELECT DISTINCT DI.nombre AS Distribuidora, PRV.nombre AS Provincia
FROM Distribuidora DI
INNER JOIN Venta VE ON DI.distribuidora_id=VE.distribuidora_id
INNER JOIN Provincia PRV ON DI.provincia_id=PRV.provincia_id
WHERE YEAR(VE.fecha)=2006
ORDER BY Distribuidora ASC;

--5. Distribuidoras a las que no se le realizo ventas
--WHERE
SELECT DI.nombre AS Distribuidora_Sin_Ventas
FROM Distribuidora DI
WHERE DI.distribuidora_id NOT IN (SELECT distribuidora_id FROM Venta)
ORDER BY Distribuidora_Sin_Ventas ASC
--JOIN
SELECT DISTINCT COUNT(DI.distribuidora_id) OVER() AS Total_Sin_Ventas, DI.nombre AS Distribuidora_Sin_Ventas
FROM Distribuidora DI
LEFT JOIN Venta VE ON DI.distribuidora_id=VE.distribuidora_id
WHERE VE.venta_id IS NULL
ORDER BY Distribuidora_Sin_Ventas ASC

--7. Mostrar que provincia y cuanto ha generado en total de ventas (S/.) en los meses de diciembre mostrar solo la mejor provincia.

  -- Provincia | Total venta S/.
   ----------------------------------
   --          |
   --WHERE
SELECT TOP 1 PRV.nombre AS Provincia, SUM(DE.cantidad*PR.precio) AS [Total venta S/.]
FROM Provincia PRV, Distribuidora DI, Venta VE, Venta_Detalle DE, Producto PR
WHERE PRV.provincia_id=DI.provincia_id
AND DI.distribuidora_id=VE.distribuidora_id
AND VE.venta_id=DE.venta_id
AND DE.produc_id=PR.produc_id
AND MONTH(VE.fecha)=12
GROUP BY PRV.nombre
ORDER BY [Total venta S/.] DESC
--JOIN

SELECT TOP 1 PRV.nombre AS Provincia, SUM(DE.cantidad*PR.precio) AS [Total venta S/.]
FROM Provincia PRV
INNER JOIN Distribuidora DI ON PRV.provincia_id=DI.provincia_id
INNER JOIN Venta VE ON DI.distribuidora_id=VE.distribuidora_id
INNER JOIN Venta_Detalle DE ON VE.venta_id=DE.venta_id
INNER JOIN Producto PR ON DE.produc_id=PR.produc_id
WHERE MONTH(VE.fecha)=12
GROUP BY PRV.nombre
ORDER BY [Total venta S/.] DESC;

--9. Mostrarla cantidad de productos (número de botellas) vendidos en los meses de verano (enero-marzo) agrupados por año.

   --Cantidad de productos  |  Año
   ------------------------------------------
  --                        |
  --WHERE
SELECT SUM(DE.cantidad) AS [Cantidad de productos], YEAR(VE.fecha) AS Año
FROM Venta VE, Venta_Detalle DE
WHERE VE.venta_id=DE.venta_id
AND MONTH(VE.fecha) BETWEEN 1 AND 3
GROUP BY YEAR(VE.fecha)
ORDER BY Año ASC
--JOIN
SELECT SUM(DE.cantidad) AS [Cantidad de productos], YEAR(VE.fecha) AS Año
FROM Venta VE
INNER JOIN Venta_Detalle DE ON VE.venta_id=DE.venta_id
WHERE MONTH(VE.fecha) IN (1, 2, 3)
GROUP BY YEAR(VE.fecha)
ORDER BY Año ASC;

--11 Listar cuanto perdió la empresa por distribuir gaseosas de envase plástico (descartable) 
--por año, considerar  cada botella descartable tiene un costo de S/.0.20
 -- Años | Perdida
 --   -------------------
     --    |  
--------------INNER JOIN------------------------------------------------
SELECT YEAR(VE.fecha) AS AÑO, SUM(vd.cantidad*0.2) AS UTILIDAD
FROM Venta VE
INNER JOIN Venta_Detalle VD
ON VE.venta_id = VD.venta_id
INNER JOIN Producto PR
ON VD.produc_id = PR.produc_id
INNER JOIN TipoEnvase TE
ON PR.tipo_id = TE.tipo_id
WHERE TE.descTipo = 'Plastico'
GROUP BY YEAR(VE.fecha)
--WHERE
SELECT YEAR(VE.fecha) AS AÑO, SUM(vd.cantidad*0.2) AS UTILIDAD
FROM Venta VE, Venta_Detalle VD, Producto PR, TipoEnvase TI
WHERE  VE.venta_id = VD.venta_id AND VD.produc_id = PR.produc_id AND 
PR.tipo_id = TI.tipo_id AND TI.descTipo = 'Plastico'
GROUP BY YEAR(VE.fecha)
--13 La distribuidora a la que se genero la mayor venta entre los años 2004 al 2006
 --  Distribuidora ! Total Venta  !  id_venta ! Año
 ----------------------------------------------------------
         --           !              !           !           
--JOIN
SELECT TOP 1 DI.nombre AS DISTRIBUIDORA, SUM(VD.cantidad*PR.precio) AS TOTALVENTA, VE.venta_id AS IDVENTA, VE.fecha AS AÑO
FROM Distribuidora DI
INNER JOIN Venta VE
ON DI.distribuidora_id=VE.distribuidora_id
INNER JOIN Venta_Detalle VD
ON VE.venta_id = VD.venta_id
INNER JOIN Producto PR
ON VD.produc_id = PR.produc_id
WHERE YEAR(VE.fecha) IN (2004,2005,2006) 
GROUP BY DI.nombre, VE.venta_id , VE.fecha
ORDER BY TOTALVENTA DESC
--WHERE
SELECT TOP 1 DI.nombre AS DISTRIBUIDORA, SUM(VD.cantidad*PR.precio) AS TOTALVENTA, VE.venta_id AS IDVENTA, VE.fecha AS AÑO
FROM Distribuidora DI, Venta VE, Producto PR, Venta_Detalle VD
WHERE DI.distribuidora_id = VE.distribuidora_id AND VE.venta_id = VD.venta_id AND VD.produc_id = PR.produc_id
AND YEAR(VE.fecha) IN (2004,2005,2006) 
GROUP BY DI.nombre, VE.fecha, VE.venta_id
ORDER BY TOTALVENTA DESC 
--15 Utilidad (precio*cantidad-costo*cantidad) generada por distribuidora desde el año 2002 hasta el año 2006
    --Distribuidora | Utilidad
  --  ----------------------------------
             --     |
--JOIN
SELECT DI.nombre AS NOMBRE, SUM(PR.precio*VD.cantidad-PR.costo*VD.cantidad) AS UTILIDAD
FROM Distribuidora DI
INNER JOIN Venta VE
ON DI.distribuidora_id = VE.distribuidora_id
INNER JOIN Venta_Detalle VD
ON VE.venta_id = VD.venta_id
INNER JOIN Producto PR
ON VD.produc_id = PR.produc_id
WHERE YEAR(VE.fecha) BETWEEN 2002 AND 2006
GROUP BY DI.nombre 
---WHERE
SELECT DI.nombre AS NOMBRE, SUM(PR.precio*VD.cantidad-PR.costo*VD.cantidad) AS UTILIDAD
FROM Distribuidora DI, Venta VE, Venta_Detalle VD, Producto PR
WHERE DI.distribuidora_id=VE.distribuidora_id AND VE.venta_id = VD.venta_id AND VD.produc_id = PR.produc_id
AND YEAR(VE.fecha) BETWEEN 2002 AND 2006
GROUP BY DI.nombre
--17 Mostrar en que año se obtuvo la mejor cantidad
--de ventas pertenecientes la distribuidora a la provincia de Huacho.
--Año  |  Cantidad de Ventas  |  Provincia 
   --  -----------------------------------------------------
     --    |                     |
----JOIN
SELECT TOP 1 YEAR(VE.fecha) AS AÑO, SUM(VD.cantidad) AS CANTIDAD, PR.nombre AS PROVINCIA 
FROM Provincia PR
INNER JOIN Distribuidora DI
ON PR.provincia_id = DI.provincia_id
INNER JOIN Venta VE
ON DI.distribuidora_id = VE.distribuidora_id
INNER JOIN Venta_Detalle VD
ON VE.venta_id = VD.venta_id
WHERE PR.nombre = 'Huacho'
GROUP BY YEAR(VE.fecha), PR.nombre
ORDER BY cantidad DESC
---WHERE
SELECT TOP 1 YEAR(VE.fecha) AS AÑO, SUM(VD.cantidad) AS CANTIDAD, PR.nombre AS PROVINCIA
FROM Provincia PR, Distribuidora DI,Venta VE, Venta_Detalle VD 
WHERE PR.provincia_id = DI.provincia_id AND DI.distribuidora_id = VE.distribuidora_id AND VE.venta_id = VD.venta_id
AND PR.nombre = 'Huacho'
GROUP BY YEAR(VE.fecha), PR.nombre
ORDER BY cantidad DESC
--19 Mostrar el total de ventas de las distribuidoras de la provincia de huacho en los años 2005 y 2006 
 --Total Venta | Años | Provincia
--   -------------------------------
   --             |      |
-- JOIN
SELECT  SUM(VD.cantidad*PU.precio) AS TOTALVENTA, YEAR(VE.fecha) AS AÑO, PR.nombre AS PROVINCIA
FROM Provincia PR
INNER JOIN Distribuidora DR
ON PR.provincia_id = DR.provincia_id
INNER JOIN Venta VE
ON  DR.distribuidora_id = VE.distribuidora_id
INNER JOIN Venta_Detalle VD
ON VE.venta_id = VD.venta_id
INNER JOIN Producto PU
ON  VD.produc_id = PU.produc_id
WHERE PR.nombre = 'Huacho' AND YEAR(VE.fecha) BETWEEN 2005 AND 2006
GROUP BY YEAR(VE.fecha) , PR.nombre
--WHERE
SELECT  SUM(VD.cantidad*PU.precio) AS TOTALVENTA, YEAR(VE.fecha) AS AÑO, PR.nombre AS PROVINCIA
FROM Provincia PR, Distribuidora DR, Venta VE, Venta_Detalle VD, Producto PU
WHERE PR.provincia_id = DR.provincia_id AND DR.distribuidora_id = VE.distribuidora_id AND VE.venta_id = VD.venta_id
AND VD.produc_id = PU.produc_id AND PR.nombre = 'Huacho' AND YEAR(VE.fecha) BETWEEN 2005 AND 2006
GROUP BY YEAR(VE.fecha) , PR.nombre


--21.- Cuanto se cobro por total de IGV en los diferentes años, igv=total*0.19, solo de los comprobantes tipo factura --------
--Años | Total IGV
--    ----------------
  --       |          
--WHERE
SELECT YEAR(VE.fecha) AS AÑO,SUM((PR.precio*VD.cantidad)*0.19) AS [TOTAL IGV]
FROM Comprobante CO, Venta VE, Venta_Detalle VD,Producto PR
WHERE CO.comprobante_id=VE.comprobante_id AND VE.venta_id=VD.venta_id AND PR.produc_id=VD.produc_id AND
CO.comprobante_id='2'
GROUP BY CO.comprobante_id ,YEAR(VE.fecha)
--JOIN
SELECT YEAR(VE.fecha)AS AÑO, SUM((PR.precio*VD.cantidad)*0.19) AS [TOTAL IGV]
FROM Comprobante CO INNER JOIN VENTA VE ON CO.comprobante_id=VE.comprobante_id
                                        INNER JOIN Venta_Detalle VD ON VE.venta_id=VD.venta_id
										INNER JOIN Producto PR ON PR.produc_id=VD.produc_id 
										AND CO.comprobante_id='2'
GROUP BY CO.comprobante_id,YEAR(VE.fecha)

--23.-La mejor venta por año y a que distribuidora fue realizada ------------
--Distribuidora | Venta |  Años
 --  --------------------------------
 --                |       |
--WHERE
SELECT nombre, Años, Venta_Total
FROM (
    SELECT
        DI.nombre as nombre,
        YEAR(VE.fecha) AS Años,
        SUM(PR.precio * VD.cantidad) AS Venta_Total,
      
        ROW_NUMBER() OVER (PARTITION BY YEAR(VE.fecha) ORDER BY SUM(PR.precio * VD.cantidad) DESC) as Posicion_Anual
    FROM
        Distribuidora DI,
        Venta VE,
        Venta_Detalle VD,
        Producto PR
    WHERE
        DI.distribuidora_id = VE.distribuidora_id
        AND VE.venta_id = VD.venta_id
        AND PR.produc_id = VD.produc_id
    GROUP BY
        DI.nombre,
        YEAR(VE.fecha)
) AS VentasRankeadas
WHERE Posicion_Anual = 1 
ORDER BY Años;
--JOIN
SELECT nombre , años, precio_total 
FROM(
SELECT  DI.nombre AS nombre,YEAR(VE.fecha) AS años ,SUM(PR.precio*VD.cantidad) AS precio_total,
ROW_NUMBER() OVER (PARTITION BY YEAR(VE.fecha) ORDER BY SUM(PR.precio * VD.cantidad) DESC) as Posicion_Anual
FROM Distribuidora DI INNER JOIN VENTA VE ON DI.distribuidora_id=VE.distribuidora_id 
                                       INNER JOIN Venta_Detalle VD ON VE.venta_id=VD.venta_id
									   INNER JOIN Producto PR ON PR.produc_id=VD.produc_id
 
 GROUP BY  DI.nombre,YEAR(VE.fecha)
 ) AS VentasRankeadas
 WHERE Posicion_Anual=1
 ORDER BY años


 --25 La distribuidora mas antigua y el dia, mes y año que ingreso.--------
 --where

 SELECT TOP 1 DI.nombre,DAY(DI.año_ingreso) AS DIA,MONTH(DI.año_ingreso)AS MES,YEAR(DI.año_ingreso) AS AÑO
 FROM Distribuidora DI
 ORDER BY AÑO,MES,DIA ASC

 --JOIN
 SELECT TOP 1 DI.nombre,DAY(DI.año_ingreso) AS DIA,MONTH(DI.año_ingreso)AS MES,YEAR(DI.año_ingreso) AS AÑO
 FROM  Distribuidora DI
  ORDER BY AÑO,MES,DIA ASC
  --27 Cual es la distribuidora que realizo la mejor compra en el mes de julio en todos los años-----------

  --WHERE
  SELECT nombre, años, julio, mejor_compra_menor
  FROM(
  SELECT DI.nombre,YEAR(VE.fecha) AS AÑOS ,MONTH(VE.fecha) AS JULIO,SUM(VD.cantidad*PR.costo) AS MEJOR_COMPRA_MENOR,
  ROW_NUMBER() OVER (PARTITION BY YEAR(VE.fecha) ORDER BY SUM(PR.costo * VD.cantidad) ASC) as Posicion_Anual
  FROM Distribuidora DI, VENTA VE ,Venta_Detalle VD, Producto PR
  WHERE DI.distribuidora_id=VE.distribuidora_id AND VE.venta_id=VD.venta_id AND PR.produc_id=VD.produc_id AND
  MONTH(VE.fecha)=7
  GROUP BY DI.nombre,YEAR(VE.fecha),MONTH(VE.fecha)
  ) AS RANKEO
  WHERE Posicion_Anual=1
  ORDER BY AÑOS
  --JOIN
  SELECT nombre, años, julio, mejor_compra_menor
  FROM(
  SELECT DI.nombre,YEAR(VE.fecha) AS AÑOS ,MONTH(VE.fecha) AS JULIO,SUM(VD.cantidad*PR.costo) AS MEJOR_COMPRA_MENOR,
  ROW_NUMBER() OVER (PARTITION BY YEAR(VE.fecha) ORDER BY SUM(PR.costo * VD.cantidad) ASC) as Posicion_Anual
  FROM  Distribuidora DI INNER JOIN VENTA VE ON DI.distribuidora_id =VE.distribuidora_id
                            INNER JOIN Venta_Detalle VD ON VE.venta_id=VD.venta_id
							INNER JOIN Producto PR ON PR.produc_id=VD.produc_id
							AND MONTH(VE.fecha)=7
GROUP BY DI.nombre,YEAR(VE.fecha),MONTH(VE.fecha)
							) AS RANKEO

WHERE Posicion_Anual =1
ORDER BY AÑOS
--29-Cuantas botellas de vidrio inka kola se vendieron en los meses de verano desde el año 2000 al 2006----------
--WHERE
SELECT TE.descTipo AS TIPO,YEAR(VE.fecha) AS AÑO,SUM(VD.cantidad) AS CANTIDAD
FROM Venta VE, Venta_Detalle VD, Producto PR ,TipoEnvase TE
WHERE VE.venta_id=VD.venta_id AND PR.produc_id=VD.produc_id AND TE.tipo_id=PR.tipo_id AND
 MONTH(VE.fecha) IN (1,2,3) AND YEAR(VE.fecha) BETWEEN 2000 AND 2006 AND  TE.descTipo ='vidrio'
 GROUP BY  TE.descTipo ,YEAR(VE.fecha)
 ORDER BY AÑO
 
--JOIN
SELECT TE.descTipo AS TIPO,YEAR(VE.fecha) AS AÑO,SUM(VD.cantidad) AS CANTIDAD
FROM VENTA VE INNER JOIN Venta_Detalle VD ON VE.venta_id=VD.venta_id
                               INNER JOIN Producto PR ON PR.produc_id=VD.produc_id 
							   INNER JOIN TipoEnvase TE ON TE.tipo_id=PR.tipo_id AND
 MONTH(VE.fecha) IN (1,2,3) AND YEAR(VE.fecha) BETWEEN 2000 AND 2006 AND  TE.descTipo ='vidrio'
 GROUP BY  TE.descTipo ,YEAR(VE.fecha)
  ORDER BY AÑO











