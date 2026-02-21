USE DB_venta

GO
SELECT CL.nombCli+' '+CL.apelCli AS [NOMBRES Y APELLIDOS],CL.rucCli AS RUC	,CL.Id_distrito,DI.nombDis
FROM Cliente CL , Distrito DI
WHERE CL.Id_distrito=DI.Id_distrito
ORDER BY CL.apelCli DESC 
--ASC
SELECT*FROM [dbo].[Distrito]
SELECT*FROM Articulo
SELECT*FROM Categoria
SELECT*FROM Tipo
--*******************************************************************************************************************************
--LISTAR LOS CLIENTES QUE PERTENECEN A LOS DISTRITOS DE ANCON, ATE, CERCADO DE LIMA
SELECT CL.nombCli,CL.apelCli,DI.nombDis
FROM Cliente CL , Distrito DI
WHERE CL.Id_distrito=DI.Id_distrito AND [nombDis] IN ('ANCON','ATE','CERCADO DE LIMA')
--LISTAR LOS ARTICULOS CUYO PRECIO VENTA ESTE ENTRE 100 A 800, DE TIPO ACCESORIO
SELECT AR.descArt, AR.pvenArt, TI.descripcion,CA.descripcion
FROM ARTICULO AR, CATEGORIA CA, TIPO TI
WHERE AR.Id_categ=CA.Id_categ AND CA.id_tipo=TI.id_tipo AND
AR.pvenArt BETWEEN 100 AND 800 AND TI.descripcion= 'PERIFERICO'
--********************************************************************************************************************************
--LISTAR LOS CLIENTES QUE COMPRARON EN EL AÑO 2023 EN EL MES NAVIDAD
SELECT DISTINCT CL.nombCli, CL.apelCli--,YEAR(Fa.fechFac)
FROM CLIENTE CL, FACTURA FA
WHERE CL.Id_cliente=FA.Id_cliente AND YEAR(FA.fechFac) IN (2023,2006) AND MONTH(FA.fechFac)=12
--*******************************************************************************************************************************
--LISTAR LOS CLIENTES QUE COMPRARON MONITOR EN LOS MESES DE VERANO
SELECT*FROM Categoria
SELECT DISTINCT CL.nombCli,Cl.apelCli --,CA.descripcion  , MONTH(FA.fechFac)
FROM Cliente CL, Factura FA, Categoria CA
WHERE Cl.Id_cliente=FA.Id_cliente AND MONTH(FA.fechFac)  IN (1,2,3) AND CA.descripcion IN ('impresora','monitor')
--LISTAR LAS FACTURAS DESDE EL AÑO 2000 HASTA EL AÑO 2006, CON SU TOTAL A PAGAR
--POR FACTURA ORDENADOS DE MAYORN A MENOR POR TOTAL MOSTRANDO EL CLIENTE
--TOTAL SEA MAYOR 1000
SELECT FA.Id_factura, YEAR(FA.fechFac) , CL.nombCli,CL.apelCli,SUM(AR.pvenArt*DE.Cantidad) 
FROM Articulo AR, Detalle DE, Factura FA, Cliente	CL
WHERE AR.Id_articulo=DE.Id_articulo AND  DE.Id_factura=FA.Id_factura AND FA.Id_cliente=CL.Id_cliente 
AND YEAR(FA.fechFac) BETWEEN 2000 AND 2006 
GROUP BY  FA.Id_factura, YEAR(FA.fechFac) , CL.nombCli,CL.apelCli
HAVING SUM(AR.pvenArt*DE.Cantidad)  >1000
ORDER BY SUM(AR.pvenArt*DE.Cantidad) DESC
--LISTAR LAS 3 FACTURAS CON MAYOR TOTAL A PAGAR DE LAS NAVIDADES DESDE EL AÑO 1999 HASTA
-- EL AÑO 2006 TOP
SELECT TOP 3 FA.Id_factura, YEAR(FA.fechFac) , CL.nombCli,CL.apelCli,SUM(AR.pvenArt*DE.Cantidad) AS TOTAL
FROM Articulo AR, Detalle DE, Factura FA, Cliente	CL
WHERE AR.Id_articulo=DE.Id_articulo AND  DE.Id_factura=FA.Id_factura AND FA.Id_cliente=CL.Id_cliente 
AND YEAR(FA.fechFac) BETWEEN 1999 AND 2006 AND MONTH(FA.fechFac)=12
GROUP BY  FA.Id_factura, YEAR(FA.fechFac) , CL.nombCli,CL.apelCli
ORDER BY TOTAL DESC
--PREMIAR AL MEJOR EMPLEADO QUE A REALIZADO LA MAYOR VENTA
SELECT TOP 1 FA.Id_factura, EM.nombEmp,EM.apelEmp,SUM(AR.pvenArt*DE.Cantidad) AS TOTAL
FROM Articulo AR, Detalle DE, Factura FA, Empleado	EM
WHERE AR.Id_articulo=DE.Id_articulo AND  DE.Id_factura=FA.Id_factura AND FA.Id_empleado=EM.Id_empleado
GROUP BY  FA.Id_factura , EM.nombEmp,EM.apelEmp
ORDER BY TOTAL DESC
----------------------JOIN-------------------------
----CONSULTAS DE UNION INTERNA--
--------------------------------------------------------------

SELECT TOP 1 FA.Id_factura, EM.nombEmp,EM.apelEmp,SUM(AR.pvenArt*DE.Cantidad) AS TOTAL
FROM Empleado	 EM INNER JOIN Factura FA ON EM.Id_empleado=FA.Id_empleado
                                   INNER JOIN Detalle DE ON FA.Id_factura=DE.Id_factura
								   INNER JOIN Articulo AR ON DE.Id_articulo=AR.Id_articulo

--WHERE AR.Id_articulo=DE.Id_articulo AND  DE.Id_factura=FA.Id_factura AND FA.Id_empleado=EM.Id_empleado
GROUP BY  FA.Id_factura , EM.nombEmp,EM.apelEmp
ORDER BY TOTAL DESC

---------CUANTAS FACTURAS SE VENDIERON EN LOS MESES DE NAVIDAD DEL AÑO 2006


----CUANTOS ARTICULOS DE CATEGORIA MONITOR SE VENDIERON EN LOS MESES DE VERANO DESDE EL AÑO 2000 HASTA EL AÑO 2006
SELECT*FROM Articulo
SELECT  AR.Id_articulo,CA.descripcion , SUM(DE.Cantidad) AS TOTAL
FROM Tipo TI INNER JOIN Categoria CA ON TI.id_tipo=CA.id_tipo
                                   INNER JOIN Articulo AR ON CA.Id_categ=AR.Id_categ
								   INNER JOIN Detalle DE ON AR.Id_articulo=DE.Id_articulo
								   INNER JOIN Factura FA ON DE.Id_factura=FA.Id_factura
								   
AND YEAR(FA.fechFac) BETWEEN 2000 AND 2006 AND MONTH(FA.fechFac)=12 AND CA.descripcion='MONITOR'
GROUP BY   AR.Id_articulo,CA.descripcion
ORDER BY TOTAL DESC

--CUANTAS FACTURAS SOBREPASARON EN SU TOTAL DE VENTA LOS 1000 SOLES 
--VENDIDOS A CLIENTES DEL DISTRITO DE ANCON ATE CERCADO DE LIMA

SELECT DISTINCT COUNT(*) OVER() AS TOTAL
FROM Distrito DI INNER JOIN Cliente CI ON DI.Id_distrito=CI.Id_distrito
                                   INNER JOIN Factura FA ON CI.Id_cliente=FA.Id_cliente
								   INNER JOIN Detalle DE ON FA.Id_factura=DE.Id_factura
								   INNER JOIN Articulo AR ON AR.Id_articulo=DE.Id_articulo
AND DI.nombDis IN ('ATE','ANCON','CERCADO DE LIMA') 
GROUP BY FA.Id_factura
HAVING SUM(DE.Cantidad*AR.pvenArt) >1000
---cuales son los clientes que compraron impresoras en los meses de navidad 

SELECT DISTINCT CL.apelCli ,CA.descripcion
FROM Tipo TI INNER JOIN Categoria CA ON TI.id_tipo=CA.id_tipo
                                   INNER JOIN Articulo AR ON CA.Id_categ=AR.Id_categ
								   INNER JOIN Detalle DE ON AR.Id_articulo=DE.Id_articulo
								   INNER JOIN Factura FA ON DE.Id_factura=FA.Id_factura
								   INNER JOIN Cliente CL ON CL.Id_cliente=FA.Id_cliente
								   
AND MONTH(FA.fechFac)=12 AND CA.descripcion='IMPRESORA'
GROUP BY   CA.descripcion,CL.apelCli
ORDER BY CA.descripcion DESC





