
--PRETELL HUERTA SERGIO
--1. Calcular el monto total de ventas por año.
SELECT YEAR(VE.fech_ven) AS AÑO,SUM(DV.cant_gase_ven*GA.prec_gas) AS TOTAL

FROM VENTA VE INNER JOIN DETALLE_VENTA DV ON VE.id_ven=DV.id_ven
                               INNER JOIN GASEOSA GA ON GA.codi_gas = DV.codi_gas

GROUP BY YEAR(VE.fech_ven)
ORDER BY AÑO

--2. Cuantas ventas por año se realizaron y mostrar solo el maximo total
SELECT TOP 1 YEAR(v.fech_ven) AS Anio, COUNT(v.id_ven) AS Total_Ventas
FROM VENTA v
INNER JOIN  DETALLE_VENTA dv 
ON v.id_ven = dv.id_ven
INNER JOIN  GASEOSA g 
ON dv.codi_gas = g.codi_gas
GROUP BY YEAR(v.fech_ven)
ORDER BY Total_Ventas DESC;

--6. Cuantas gaseosa de tipo vidrio fueron vendidos en el verano del 2004 
SELECT TE.desc_tip,YEAR(VE.fech_ven) AS AÑO,SUM(DV.cant_gase_ven*GA.prec_gas) AS TOTAL

FROM VENTA VE INNER JOIN DETALLE_VENTA DV ON VE.id_ven=DV.id_ven
                               INNER JOIN GASEOSA GA ON GA.codi_gas = DV.codi_gas
							   INNER JOIN TIPO_ENVASE TE ON GA.id_tip=TE.id_tip
							   AND YEAR(VE.fech_ven)=2004 AND MONTH(VE.fech_ven) IN (1,2,3) AND TE.desc_tip='VIDRIO'

GROUP BY  TE.desc_tip,YEAR(VE.fech_ven)
ORDER BY AÑO

--9. Los clientes que hallan facturado y no tengan numero de RUC 
SELECT DISTINCT CL.nomb_cli
FROM CLIENTE CL
INNER JOIN VENTA VE ON CL.codi_cli=VE.codi_cli
INNER JOIN COMPROBANTE CO ON VE.id_com=CO.id_com
WHERE (CL.ruc_cli IS NULL OR CL.ruc_cli='' OR CL.ruc_cli=' ')
AND CO.nomb_com='Factura'
ORDER BY CL.nomb_cli
--PRETELL HUERTA SERGIO
--11. Las utilidades generada por año (precio*cantidad-costo*cantidad)
SELECT
    YEAR(VE.fech_ven) AS Año,SUM(DV.cant_gase_ven * (GA.prec_gas - GA.cost_gas)) AS Utilidad_Total

FROM
    VENTA VE INNER JOIN  DETALLE_VENTA DV ON VE.id_ven = DV.id_ven
                       INNER JOIN GASEOSA GA ON DV.codi_gas = GA.codi_gas 

GROUP BY  YEAR(VE.fech_ven) 
ORDER BY Año;

--8. Los clientes a la que se genero la mayor venta entre los aÑos 2004 al 2006
SELECT *FROM CLIENTE
SELECT 
    CL.nomb_cli AS Nombre_Cliente,
    SUM(DV.cant_gase_ven * GA.prec_gas) AS Venta_Total_Generada
FROM 
    CLIENTE CL 
INNER JOIN 
    VENTA VE ON CL.codi_cli = VE.codi_cli
INNER JOIN 
    DETALLE_VENTA DV ON VE.id_ven = DV.id_ven
INNER JOIN 
    GASEOSA GA ON DV.codi_gas = GA.codi_gas
WHERE 
    YEAR(VE.fech_ven) BETWEEN 2004 AND 2006
GROUP BY
    CL.codi_cli, CL.nomb_cli 
ORDER BY
    Venta_Total_Generada DESC;



-- 16. Mostrar el monto de las utilidades generadas por año (precio*cantidad-costo*cantidad) 
--     en forma descendente por utilidad

SELECT
    YEAR(VE.fech_ven) AS Año,SUM(DV.cant_gase_ven * (GA.prec_gas - GA.cost_gas)) AS Utilidad_Total
FROM
    VENTA VE INNER JOIN DETALLE_VENTA DV ON VE.id_ven = DV.id_ven
                      INNER JOIN GASEOSA GA ON DV.codi_gas = GA.codi_gas 
GROUP BY
    YEAR(VE.fech_ven) 

ORDER BY
    Utilidad_Total DESC; 

	-- 19. Promedio de ventas realizadas por año

SELECT
    YEAR(VE.fech_ven) AS Año,
    AVG(Total_Venta_Por_Transaccion) AS Promedio_Venta_Anual
FROM
    VENTA VE
INNER JOIN
    (
  
        SELECT 
            DV.id_ven,
            SUM(DV.cant_gase_ven * GA.prec_gas) AS Total_Venta_Por_Transaccion
        FROM 
            DETALLE_VENTA DV
        INNER JOIN 
            GASEOSA GA ON DV.codi_gas = GA.codi_gas
        GROUP BY 
            DV.id_ven
    ) AS Venta_Detalle ON VE.id_ven = Venta_Detalle.id_ven
GROUP BY
    YEAR(VE.fech_ven)
ORDER BY
    Año;



