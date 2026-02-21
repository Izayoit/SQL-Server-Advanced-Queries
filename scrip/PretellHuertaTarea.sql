
--1. Calcular el monto total de ventas por año.
--join
SELECT YEAR(v.fech_ven) AS año,
       SUM(g.prec_gas * dv.cant_gase_ven) AS total_ventas
FROM VENTA v
INNER JOIN DETALLE_VENTA dv ON v.id_ven = dv.id_ven
INNER JOIN GASEOSA g ON dv.codi_gas = g.codi_gas
GROUP BY YEAR(v.fech_ven);
--where
SELECT
    YEAR(V.fech_ven) AS Año,
    SUM(D.cant_gase_ven * G.prec_gas) AS MontoTotal
FROM
    VENTA V,
    DETALLE_VENTA D,
    GASEOSA G
WHERE
    V.ID_ven = D.ID_ven AND
    D.codi_gas = G.codi_gas
GROUP BY YEAR(v.fech_ven)

--2. Cuantas ventas por año se realizaron y mostrar solo el maximo total
--join
SELECT TOP 1 
             COUNT(*) AS total_ventas
FROM VENTA
GROUP BY YEAR(fech_ven)
ORDER BY total_ventas DESC
--where
SELECT TOP 1
    COUNT(V.ID_ven) AS MaximoTotalVentas
FROM
    VENTA V
GROUP BY
    YEAR(V.fech_ven)
ORDER BY
    MaximoTotalVentas DESC


--3. Gaseosa más vendida en verano (2004–2006)
--join
SELECT año, nomb_gas, total_vendido
FROM (
    SELECT YEAR(v.fech_ven) AS año,
           g.nomb_gas,
           SUM(dv.cant_gase_ven) AS total_vendido,
           RANK() OVER(PARTITION BY YEAR(v.fech_ven)
                       ORDER BY SUM(dv.cant_gase_ven) DESC) AS r
    FROM VENTA v
    INNER JOIN DETALLE_VENTA dv ON v.id_ven = dv.id_ven
    INNER JOIN GASEOSA g ON dv.codi_gas = g.codi_gas
    AND MONTH(v.fech_ven) BETWEEN 1 AND 3
      AND YEAR(v.fech_ven) BETWEEN 2004 AND 2006
    GROUP BY YEAR(v.fech_ven), g.nomb_gas
) x
WHERE r = 1;
--where
SELECT
    T.Año,
    T.nomb_gas,
    T.TotalVendido
FROM (
    SELECT
        YEAR(V.fech_ven) AS Año,
        G.nomb_gas,
        SUM(D.cant_gase_ven) AS TotalVendido,
        ROW_NUMBER() OVER(PARTITION BY YEAR(V.fech_ven) ORDER BY SUM(D.cant_gase_ven) DESC) AS rn
    FROM
        VENTA V,
        DETALLE_VENTA D,
        GASEOSA G
    WHERE
        V.ID_ven = D.ID_ven AND
        D.codi_gas = G.codi_gas AND
        MONTH(V.fech_ven) IN (1, 2, 3) AND
        YEAR(V.fech_ven) IN (2004, 2005, 2006)
    GROUP BY
        YEAR(V.fech_ven), G.nomb_gas
) T
WHERE
    T.rn = 1;
--4. Provincia que más productos de envase vidrio compró
--join
SELECT TOP 1 p.nomb_pro,
       SUM(dv.cant_gase_ven) AS total_vidrio
FROM VENTA v
INNER JOIN CLIENTE c ON v.codi_cli = c.codi_cli
INNER JOIN DISTRITO d ON c.id_dis = d.id_dis
INNER JOIN PROVINCIA p ON d.id_pro = p.id_pro
INNER JOIN DETALLE_VENTA dv ON v.id_ven = dv.id_ven
INNER JOIN GASEOSA g ON dv.codi_gas = g.codi_gas
INNER JOIN TIPO_ENVASE t ON g.id_tip = t.id_tip
AND t.desc_tip = 'vidrio'
GROUP BY p.nomb_pro
ORDER BY total_vidrio DESC;
--where
SELECT TOP 1
    P.nomb_pro,
    SUM(D.cant_gase_ven) AS TotalVidrio
FROM
    PROVINCIA P,
    DISTRITO DI,
    CLIENTE C,
    VENTA V,
    DETALLE_VENTA D,
    GASEOSA G,
    TIPO_ENVASE T
WHERE
    P.id_pro = DI.id_pro AND
    DI.id_dis = C.id_dis AND
    C.codi_cli = V.codi_cli AND
    V.ID_ven = D.ID_ven AND
    D.codi_gas = G.codi_gas AND
    G.id_tip = T.id_tip AND
    T.desc_tip = 'VIDRIO' -- Asumo que 'VIDRIO' es el valor de desc_tip
GROUP BY
    P.nomb_pro
ORDER BY
    TotalVidrio DESC

--5. Total de Inka Kola vendidas en 2005 y 2006
--join
SELECT * FROM GASEOSA
SELECT SUM(dv.cant_gase_ven) AS total_inka
FROM VENTA v
INNER JOIN DETALLE_VENTA dv ON v.id_ven = dv.id_ven
INNER JOIN GASEOSA g ON dv.codi_gas = g.codi_gas
AND g.nomb_gas LIKE '%Inka Kola%'
  AND YEAR(v.fech_ven) IN (2005, 2006);
  --where
  SELECT
    SUM(D.cant_gase_ven) AS TotalInkaKola
FROM
    VENTA V,
    DETALLE_VENTA D,
    GASEOSA G
WHERE
    V.ID_ven = D.ID_ven AND
    D.codi_gas = G.codi_gas AND
    G.nomb_gas LIKE '%INKA KOLA%' AND 
    YEAR(V.fech_ven) IN (2005, 2006);
  --6. Total de gaseosas con envase vidrio vendidas en verano 2004
  --join
SELECT SUM(dv.cant_gase_ven) AS total_vidrio
FROM VENTA v
INNER JOIN DETALLE_VENTA dv ON v.id_ven = dv.id_ven
INNER JOIN GASEOSA g ON dv.codi_gas = g.codi_gas
INNER JOIN TIPO_ENVASE t ON g.id_tip = t.id_tip
AND YEAR(v.fech_ven) = 2004
  AND MONTH(v.fech_ven) BETWEEN 1 AND 3
  AND t.desc_tip = 'vidrio';
  --where
  SELECT
    SUM(D.cant_gase_ven) AS TotalVidrio2004
FROM
    VENTA V,
    DETALLE_VENTA D,
    GASEOSA G,
    TIPO_ENVASE T
WHERE
    V.ID_ven = D.ID_ven AND
    D.codi_gas = G.codi_gas AND
    G.id_tip = T.id_tip AND
    T.desc_tip = 'VIDRIO' AND -- Asumo que 'VIDRIO' es el valor de desc_tip
    YEAR(V.fech_ven) = 2004 AND
    MONTH(V.fech_ven) IN (1, 2, 3);
--7. Empleado que vendió más Inka Kola en verano
--join
SELECT TOP 1 e.nomb_emp,
       SUM(dv.cant_gase_ven) AS total_vendido
FROM VENTA v
INNER JOIN EMPLEADO e ON v.id_emp = e.id_emp
INNER JOIN DETALLE_VENTA dv ON v.id_ven = dv.id_ven
INNER JOIN GASEOSA g ON dv.codi_gas = g.codi_gas
AND g.nomb_gas LIKE '%Inka Kola%'
  AND MONTH(v.fech_ven) BETWEEN 1 AND 3
GROUP BY e.nomb_emp
ORDER BY total_vendido DESC;
--where
SELECT TOP 1
    E.nomb_emp,
    SUM(D.cant_gase_ven) AS TotalInkaKolaVendida
FROM
    EMPLEADO E,
    VENTA V,
    DETALLE_VENTA D,
    GASEOSA G
WHERE
    E.id_emp = V.id_emp AND
    V.ID_ven = D.ID_ven AND
    D.codi_gas = G.codi_gas AND
    G.nomb_gas LIKE '%INKA KOLA%' AND
    MONTH(V.fech_ven) IN (1, 2, 3)
GROUP BY
    E.nomb_emp
ORDER BY
    TotalInkaKolaVendida DESC
--8. Clientes con la mayor venta total entre 2004 y 2006
--join
SELECT TOP 1 c.nomb_cli,
       SUM(g.prec_gas * dv.cant_gase_ven) AS total_venta
FROM VENTA v
INNER JOIN CLIENTE c ON v.codi_cli = c.codi_cli
INNER JOIN DETALLE_VENTA dv ON v.id_ven = dv.id_ven
INNER JOIN GASEOSA g ON dv.codi_gas = g.codi_gas
AND YEAR(v.fech_ven) BETWEEN 2004 AND 2006
GROUP BY c.nomb_cli
ORDER BY total_venta DESC;
--where
SELECT TOP 1
    C.nomb_cli,
    SUM(D.cant_gase_ven * G.prec_gas) AS MontoTotal
FROM
    CLIENTE C,
    VENTA V,
    DETALLE_VENTA D,
    GASEOSA G
WHERE
    C.codi_cli = V.codi_cli AND
    V.ID_ven = D.ID_ven AND
    D.codi_gas = G.codi_gas AND
    YEAR(V.fech_ven) BETWEEN 2004 AND 2006
GROUP BY
    C.nomb_cli
ORDER BY
    MontoTotal DESC

--9. Clientes que facturaron y no tienen RUC
--join
SELECT DISTINCT c.nomb_cli
FROM VENTA v
INNER JOIN CLIENTE c ON v.codi_cli = c.codi_cli
AND c.ruc_cli IS NULL OR c.ruc_cli = '';
--where
SELECT DISTINCT
    C.nomb_cli
FROM
    CLIENTE C,
    VENTA V
WHERE
    C.codi_cli = V.codi_cli AND
    C.ruc_cli IS NULL OR C.ruc_cli = ''; 

--10. Clientes sin RUC que facturaron en el 1er semestre
--join
SELECT DISTINCT c.nomb_cli
FROM CLIENTE c
INNER JOIN VENTA v
    ON c.codi_cli = v.codi_cli
AND MONTH(v.fech_ven) BETWEEN 1 AND 6   
  AND (c.ruc_cli IS NULL OR c.ruc_cli = '');
  --where
  SELECT
    C.nomb_cli
FROM
    CLIENTE C
WHERE
    (C.ruc_cli IS NULL OR C.ruc_cli = '') AND
    C.codi_cli IN (
        SELECT
            V.codi_cli
        FROM
            VENTA V
        WHERE
            MONTH(V.fech_ven) BETWEEN 1 AND 6
    )
GROUP BY
    C.nomb_cli;

--11. Utilidades generadas por año
--join
SELECT YEAR(v.fech_ven) AS año,
       SUM((g.prec_gas - g.cost_gas) * dv.cant_gase_ven) AS utilidad
FROM VENTA v
INNER JOIN DETALLE_VENTA dv ON v.id_ven = dv.id_ven
INNER JOIN GASEOSA g ON dv.codi_gas = g.codi_gas
GROUP BY YEAR(v.fech_ven)
ORDER BY año;
--where
SELECT
    YEAR(V.fech_ven) AS Año,
    SUM(D.cant_gase_ven * (G.prec_gas - G.cost_gas)) AS UtilidadTotal
FROM
    VENTA V,
    DETALLE_VENTA D,
    GASEOSA G
WHERE
    V.ID_ven = D.ID_ven AND
    D.codi_gas = G.codi_gas
GROUP BY
    YEAR(V.fech_ven)
	ORDER BY Año asc


--12. Pérdida por distribuir envases plásticos por año
--join
SELECT YEAR(v.fech_ven) AS año,
       SUM(dv.cant_gase_ven * 0.20) AS perdida_plastico
FROM VENTA v
INNER JOIN DETALLE_VENTA dv ON v.id_ven = dv.id_ven
INNER JOIN GASEOSA g ON dv.codi_gas = g.codi_gas
INNER JOIN TIPO_ENVASE t ON g.id_tip = t.id_tip
AND t.desc_tip = 'plastico'
GROUP BY YEAR(v.fech_ven)
ORDER BY año;
--where
SELECT
    YEAR(V.fech_ven) AS Año,
    SUM(
        CASE
            WHEN T.desc_tip IN ('PLASTICO', 'DESCARTABLE') THEN D.cant_gase_ven * 0.20
            ELSE 0
        END
    ) AS CostoExtraPlastico
FROM
    VENTA V,
    DETALLE_VENTA D,
    GASEOSA G,
    TIPO_ENVASE T
WHERE
    V.ID_ven = D.ID_ven AND
    D.codi_gas = G.codi_gas AND
    G.id_tip = T.id_tip
GROUP BY
    YEAR(V.fech_ven)
ORDER BY Año asc


--13. Monto total de ventas de los meses de verano por año
--join
SELECT YEAR(v.fech_ven) AS año,
       SUM(g.prec_gas * dv.cant_gase_ven) AS total_verano
FROM VENTA v
INNER JOIN DETALLE_VENTA dv ON v.id_ven = dv.id_ven
INNER JOIN GASEOSA g ON dv.codi_gas = g.codi_gas
AND MONTH(v.fech_ven) BETWEEN 1 AND 3
GROUP BY YEAR(v.fech_ven)
ORDER BY año;
--where
SELECT
    YEAR(V.fech_ven) AS Año,
    SUM(D.cant_gase_ven * G.prec_gas) AS MontoTotalVerano
FROM
    VENTA V,
    DETALLE_VENTA D,
    GASEOSA G
WHERE
    V.ID_ven = D.ID_ven AND
    D.codi_gas = G.codi_gas AND
    MONTH(V.fech_ven) IN (1, 2, 3)
GROUP BY
    YEAR(V.fech_ven)
ORDER BY Año asc

--14. Año con la máxima utilidad
--join
SELECT TOP 1 YEAR(v.fech_ven) AS año,
       SUM((g.prec_gas - g.cost_gas) * dv.cant_gase_ven) AS utilidad
FROM VENTA v
INNER JOIN DETALLE_VENTA dv ON v.id_ven = dv.id_ven
INNER JOIN GASEOSA g ON dv.codi_gas = g.codi_gas
GROUP BY YEAR(v.fech_ven)
ORDER BY utilidad DESC;
--where
SELECT TOP 1
    YEAR(V.fech_ven) AS Año,
    SUM(D.cant_gase_ven * (G.prec_gas - G.cost_gas)) AS UtilidadTotal
FROM
    VENTA V,
    DETALLE_VENTA D,
    GASEOSA G
WHERE
    V.ID_ven = D.ID_ven AND
    D.codi_gas = G.codi_gas
GROUP BY
    YEAR(V.fech_ven)
ORDER BY
    UtilidadTotal DESC

--15. Tipo de gaseosa (plástico o vidrio) más vendido en diciembre
--join
SELECT TOP 1 t.desc_tip,
       SUM(dv.cant_gase_ven) AS total_vendido
FROM VENTA v
INNER JOIN DETALLE_VENTA dv ON v.id_ven = dv.id_ven
INNER JOIN GASEOSA g ON dv.codi_gas = g.codi_gas
INNER JOIN TIPO_ENVASE t ON g.id_tip = t.id_tip
AND MONTH(v.fech_ven) = 12
GROUP BY t.desc_tip
ORDER BY total_vendido DESC;
--where
SELECT TOP 1
    T.desc_tip,
    SUM(D.cant_gase_ven) AS TotalVendido
FROM
    VENTA V,
    DETALLE_VENTA D,
    GASEOSA G,
    TIPO_ENVASE T
WHERE
    V.ID_ven = D.ID_ven AND
    D.codi_gas = G.codi_gas AND
    G.id_tip = T.id_tip AND
    MONTH(V.fech_ven) = 12
GROUP BY
    T.desc_tip
ORDER BY
    TotalVendido DESC

--16. Utilidades generadas por año en orden descendente
--join
SELECT YEAR(v.fech_ven) AS año,
       SUM((g.prec_gas - g.cost_gas) * dv.cant_gase_ven) AS utilidad
FROM VENTA v
INNER JOIN DETALLE_VENTA dv ON v.id_ven = dv.id_ven
INNER JOIN GASEOSA g ON dv.codi_gas = g.codi_gas
GROUP BY YEAR(v.fech_ven)
ORDER BY utilidad DESC;
--where
SELECT
    YEAR(V.fech_ven) AS Año,
    SUM(D.cant_gase_ven * (G.prec_gas - G.cost_gas)) AS UtilidadTotal
FROM
    VENTA V,
    DETALLE_VENTA D,
    GASEOSA G
WHERE
    V.ID_ven = D.ID_ven AND
    D.codi_gas = G.codi_gas
GROUP BY
    YEAR(V.fech_ven)
ORDER BY
    UtilidadTotal DESC;
--17. Año con la mejor cantidad de ventas en la provincia de Huacho
--join
SELECT TOP 1 YEAR(v.fech_ven) AS año,
       SUM(dv.cant_gase_ven) AS total_vendido
FROM VENTA v
INNER JOIN CLIENTE c ON v.codi_cli = c.codi_cli
INNER JOIN DISTRITO d ON c.id_dis = d.id_dis
INNER JOIN PROVINCIA p ON d.id_pro = p.id_pro
INNER JOIN DETALLE_VENTA dv ON v.id_ven = dv.id_ven
AND p.nomb_pro = 'Huacho'
GROUP BY YEAR(v.fech_ven)
ORDER BY total_vendido DESC;
--where
SELECT TOP 1
    YEAR(V.fech_ven) AS Año,
    SUM(D.cant_gase_ven) AS CantidadTotal
FROM
    VENTA V,
    DETALLE_VENTA D,
    CLIENTE C,
    DISTRITO DI,
    PROVINCIA P
WHERE
    V.ID_ven = D.ID_ven AND
    V.codi_cli = C.codi_cli AND
    C.id_dis = DI.id_dis AND
    DI.id_pro = P.id_pro AND
    P.nomb_pro = 'Huacho' -- Asumo que el nombre es 'Huacho'
GROUP BY
    YEAR(V.fech_ven)
ORDER BY
    CantidadTotal DESC

--18. Provincia con mayor total de ventas en meses de verano
--join
SELECT TOP 1 p.nomb_pro,
       SUM(g.prec_gas * dv.cant_gase_ven) AS total_ventas
FROM VENTA v
INNER JOIN CLIENTE c ON v.codi_cli = c.codi_cli
INNER JOIN DISTRITO d ON c.id_dis = d.id_dis
INNER JOIN PROVINCIA p ON d.id_pro = p.id_pro
INNER JOIN DETALLE_VENTA dv ON v.id_ven = dv.id_ven
INNER JOIN GASEOSA g ON dv.codi_gas = g.codi_gas
AND MONTH(v.fech_ven) BETWEEN 1 AND 3
GROUP BY p.nomb_pro
ORDER BY total_ventas DESC;
--where
SELECT TOP 1
    P.nomb_pro,
    SUM(D.cant_gase_ven * G.prec_gas) AS MontoTotalVerano
FROM
    PROVINCIA P,
    DISTRITO DI,
    CLIENTE C,
    VENTA V,
    DETALLE_VENTA D,
    GASEOSA G
WHERE
    P.id_pro = DI.id_pro AND
    DI.id_dis = C.id_dis AND
    C.codi_cli = V.codi_cli AND
    V.ID_ven = D.ID_ven AND
    D.codi_gas = G.codi_gas AND
    MONTH(V.fech_ven) IN (1, 2, 3)
GROUP BY
    P.nomb_pro
ORDER BY
    MontoTotalVerano DESC

--19. Promedio de ventas por año
--join
SELECT YEAR(v.fech_ven) AS año,
       AVG(g.prec_gas * dv.cant_gase_ven) AS promedio_ventas
FROM VENTA v
INNER JOIN DETALLE_VENTA dv ON v.id_ven = dv.id_ven
INNER JOIN GASEOSA g ON dv.codi_gas = g.codi_gas
GROUP BY YEAR(v.fech_ven)
ORDER BY año;
--where
SELECT
    YEAR(V.fech_ven) AS Año,
    AVG(D.cant_gase_ven * G.prec_gas) AS promedio_ventas
FROM
    VENTA V,
    DETALLE_VENTA D,
    GASEOSA G
WHERE
    V.ID_ven = D.ID_ven AND
    D.codi_gas = G.codi_gas
GROUP BY
    YEAR(V.fech_ven)
ORDER BY
    Año;
--20. Máxima venta por año pero solo provincia de Huacho
--join
SELECT TOP 1 total_ventas
FROM (
    SELECT     SUM(g.prec_gas * dv.cant_gase_ven) AS total_ventas
    FROM VENTA v
    INNER JOIN CLIENTE c ON v.codi_cli = c.codi_cli
    INNER JOIN DISTRITO d ON c.id_dis = d.id_dis
    INNER JOIN PROVINCIA p ON d.id_pro = p.id_pro
    INNER JOIN DETALLE_VENTA dv ON v.id_ven = dv.id_ven
    INNER JOIN GASEOSA g ON dv.codi_gas = g.codi_gas
    AND p.nomb_pro = 'Huacho'
    GROUP BY YEAR(v.fech_ven)
) x
ORDER BY total_ventas DESC;
--WHERE
SELECT TOP 1
    SUM(D.cant_gase_ven * G.prec_gas) AS MaximaVentaAnual
FROM
    VENTA V
INNER JOIN
    DETALLE_VENTA D ON V.ID_ven = D.ID_ven
INNER JOIN
    GASEOSA G ON D.codi_gas = G.codi_gas
INNER JOIN
    CLIENTE C ON V.codi_cli = C.codi_cli
INNER JOIN
    DISTRITO DI ON C.id_dis = DI.id_dis
INNER JOIN
    PROVINCIA P ON DI.id_pro = P.id_pro
WHERE
    P.nomb_pro = 'Huacho'
GROUP BY
    YEAR(V.fech_ven)
ORDER BY
    MaximaVentaAnual DESC

--21. Total de ventas de meses de verano agrupados por año
--join
SELECT YEAR(v.fech_ven) AS año,
       SUM(g.prec_gas * dv.cant_gase_ven) AS total_verano
FROM VENTA v
INNER JOIN DETALLE_VENTA dv ON v.id_ven = dv.id_ven
INNER JOIN GASEOSA g ON dv.codi_gas = g.codi_gas
AND MONTH(v.fech_ven) BETWEEN 1 AND 3
GROUP BY YEAR(v.fech_ven)
ORDER BY año;
--where
SELECT
    YEAR(V.fech_ven) AS Año,
    SUM(D.cant_gase_ven * G.prec_gas) AS MontoTotalVerano
FROM
    VENTA V
INNER JOIN
    DETALLE_VENTA D ON V.ID_ven = D.ID_ven
INNER JOIN
    GASEOSA G ON D.codi_gas = G.codi_gas
WHERE
    MONTH(V.fech_ven) IN (1, 2, 3)
GROUP BY
    YEAR(V.fech_ven)
ORDER BY Año asc
--22. Empleado con mayor venta en diciembre de cada año
--join
SELECT año, nomb_emp, total_venta
FROM (
    SELECT YEAR(v.fech_ven) AS año,
           e.nomb_emp,
           SUM(g.prec_gas * dv.cant_gase_ven) AS total_venta,
           RANK() OVER(PARTITION BY YEAR(v.fech_ven)
                       ORDER BY SUM(g.prec_gas * dv.cant_gase_ven) DESC) AS r
    FROM VENTA v
    INNER JOIN EMPLEADO e ON v.id_emp = e.id_emp
    INNER JOIN DETALLE_VENTA dv ON v.id_ven = dv.id_ven
    INNER JOIN GASEOSA g ON dv.codi_gas = g.codi_gas
    AND MONTH(v.fech_ven) = 12
    GROUP BY YEAR(v.fech_ven), e.nomb_emp
) x
WHERE r = 1;
--where
SELECT
    T.Año,
    T.nomb_emp,
    T.MontoTotalVenta
FROM (
    SELECT
        YEAR(V.fech_ven) AS Año,
        E.nomb_emp,
        SUM(D.cant_gase_ven * G.prec_gas) AS MontoTotalVenta,
        ROW_NUMBER() OVER(PARTITION BY YEAR(V.fech_ven) ORDER BY SUM(D.cant_gase_ven * G.prec_gas) DESC) AS rn
    FROM
        EMPLEADO E
    INNER JOIN
        VENTA V ON E.id_emp = V.id_emp
    INNER JOIN
        DETALLE_VENTA D ON V.ID_ven = D.ID_ven
    INNER JOIN
        GASEOSA G ON D.codi_gas = G.codi_gas
    WHERE
        MONTH(V.fech_ven) = 12
    GROUP BY
        YEAR(V.fech_ven), E.nomb_emp
) AS T
WHERE
    T.rn = 1;
--23. Empleado que generó mayor utilidad por año
--join
SELECT año, nomb_emp, utilidad
FROM (
    SELECT YEAR(v.fech_ven) AS año,
           e.nomb_emp,
           SUM((g.prec_gas - g.cost_gas) * dv.cant_gase_ven) AS utilidad,
           RANK() OVER(PARTITION BY YEAR(v.fech_ven)
                       ORDER BY SUM((g.prec_gas - g.cost_gas) * dv.cant_gase_ven) DESC) AS r
    FROM VENTA v
    INNER JOIN EMPLEADO e ON v.id_emp = e.id_emp
    INNER JOIN DETALLE_VENTA dv ON v.id_ven = dv.id_ven
    INNER JOIN GASEOSA g ON dv.codi_gas = g.codi_gas
    GROUP BY YEAR(v.fech_ven), e.nomb_emp
) x
WHERE r = 1;
--where
SELECT
    T.Año,
    T.nomb_emp,
    T.Utilidad
FROM (
    SELECT
        YEAR(V.fech_ven) AS Año,
        E.nomb_emp,
        SUM(D.cant_gase_ven * (G.prec_gas - G.cost_gas)) AS Utilidad,
        ROW_NUMBER() OVER(PARTITION BY YEAR(V.fech_ven) ORDER BY SUM(D.cant_gase_ven * (G.prec_gas - G.cost_gas)) DESC) AS rn
    FROM
        EMPLEADO E
    INNER JOIN
        VENTA V ON E.id_emp = V.id_emp
    INNER JOIN
        DETALLE_VENTA D ON V.ID_ven = D.ID_ven
    INNER JOIN
        GASEOSA G ON D.codi_gas = G.codi_gas
    GROUP BY
        YEAR(V.fech_ven), E.nomb_emp
) AS T
WHERE
    T.rn = 1;
--24. Gaseosa más preferida en todos los veranos
--join
SELECT TOP 1 g.nomb_gas,
       SUM(dv.cant_gase_ven) AS total_vendido
FROM VENTA v
INNER JOIN DETALLE_VENTA dv ON v.id_ven = dv.id_ven
INNER JOIN GASEOSA g ON dv.codi_gas = g.codi_gas
AND MONTH(v.fech_ven) BETWEEN 1 AND 3
GROUP BY g.nomb_gas
ORDER BY total_vendido DESC;
--where
SELECT TOP 1
    G.nomb_gas,
    SUM(D.cant_gase_ven) AS CantidadTotal
FROM
    VENTA V
INNER JOIN
    DETALLE_VENTA D ON V.ID_ven = D.ID_ven
INNER JOIN
    GASEOSA G ON D.codi_gas = G.codi_gas
WHERE
    MONTH(V.fech_ven) IN (1, 2, 3)
GROUP BY
    G.nomb_gas
ORDER BY
    CantidadTotal DESC

--25. Clientes a los que no se les hizo ninguna venta
--join
SELECT c.nomb_cli
FROM CLIENTE c
LEFT JOIN VENTA v ON c.codi_cli = v.codi_cli
WHERE v.id_ven IS NULL;
--where
SELECT
    C.nomb_cli
FROM
    CLIENTE C
WHERE
    C.codi_cli NOT IN (
        SELECT
            V.codi_cli
        FROM
            VENTA V
    );





































