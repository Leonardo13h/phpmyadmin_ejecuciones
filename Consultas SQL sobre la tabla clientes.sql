-- Agrupar por país y filtrar países con más de 5 clientes:
SELECT pais, COUNT(*) AS total_clientes
FROM clientes
GROUP BY pais
HAVING COUNT(*) > 1
ORDER BY total_clientes DESC;

-- Categorías de clientes con un gasto promedio superior a 2000:
SELECT ciudad, 
       AVG(puntos_fidelidad) AS puntos_promedio,
       COUNT(*) AS total_clientes
FROM clientes
GROUP BY ciudad
HAVING AVG(puntos_fidelidad) > 2000
ORDER BY puntos_promedio DESC;

-- Ciudades con clientes que tienen más de 2000 puntos de fidelidad en promedio:
SELECT ciudad, 
       AVG(puntos_fidelidad) AS puntos_promedio,
       COUNT(*) AS total_clientes
FROM lista_clientes
GROUP BY ciudad
HAVING AVG(puntos_fidelidad) > 2000
ORDER BY puntos_promedio DESC;

-- Rangos de edad con más de 10 clientes:
SELECT 
    CASE 
        WHEN edad < 20 THEN 'Menos de 20'
        WHEN edad BETWEEN 20 AND 29 THEN '20-29'
        WHEN edad BETWEEN 30 AND 39 THEN '30-39'
        WHEN edad BETWEEN 40 AND 49 THEN '40-49'
        ELSE '50 o más'
    END AS grupo_edad,
    COUNT(*) AS cantidad_clientes,
    SUM(compras_totales) AS total_compras
FROM clientes
GROUP BY CASE 
    WHEN edad < 20 THEN 'Menos de 20'
    WHEN edad BETWEEN 20 AND 29 THEN '20-29'
    WHEN edad BETWEEN 30 AND 39 THEN '30-39'
    WHEN edad BETWEEN 40 AND 49 THEN '40-49'
    ELSE '50 o más'
END
ORDER BY cantidad_clientes DESC;

-- Cantidad de Clientes registrados por año:
SELECT
 YEAR(fecha_registro) AS año_registro,
 COUNT(*) AS cantidad_clientes
FROM clientes 
GROUP by YEAR(fecha_registro)
HAVING año_registro > 2021
ORDER by año_registro DESC;
