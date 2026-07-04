---------------------------------------------
Evaluación Final Módulo 5 – SQL
---------------------------------------------

A continuacion voy a detallar paso a paso lo que fui haciendo para el desarrollo del encargo y los problemas y soluciones que fui encontrando en el camino, pueden ver todas las capturas de mi proceso en la carpeta de img, se deben ordenar por fecha de creación para ver la continuidad del desarrollo.


Desarrollo paso a paso:

---------------------
--- PARTE 1: JOIN ---
---------------------


01. Creación de tablas iniciales  
Se definieron las tablas reparto_soltera_otra_vez y reparto_papi_ricky con sus columnas principales (nombre, temporadas/capitulos, protagonico, sueldo). Luego se insertaron los datos de todos los actores.


02. Consultas con JOIN  
Se realizaron consultas para:

- Obtener actores que participaron en ambas teleseries y calcular la suma de sus sueldos.

- Listar actores exclusivos de Soltera Otra Vez con sueldo mayor a 90.

- Mostrar actores con sueldo inferior a 85 que actuaron en una sola teleserie.



----------------------------------------
--- PARTE 2: MODELO ENTIDAD RELACIÓN ---
----------------------------------------


01. Modelo Entidad-Relación  
Se rediseñó el esquema con tres entidades:

- actores (id_actor, nombre, sueldo)

- teleseries (id_teleserie, nombre, temporadas/capitulos)

- reparto_actores (id_reparto, id_actor, id_teleserie, protagonico)
Este modelo refleja la relación muchos-a-muchos entre actores y teleseries.

02. Carga de datos en el nuevo modelo: 
Se insertaron todos los actores en la tabla actores, las teleseries en teleseries y las relaciones en reparto_actores, indicando si cada actor fue protagonista o secundario.

03. Errores detectados y soluciones:

- Actores repetidos varias veces: se debió a que ejecute los INSERT más de una vez. Se solucionó con TRUNCATE TABLE reparto_actores RESTART IDENTITY; antes de volver a insertarlos nuevamente.

- Confusión entre tablas viejas y nuevas: se solucionó eliminando las tablas de la Parte 1 con DROP TABLE IF EXISTS y trabajando solo con el modelo nuevo.

04. Consulta final  
Se ejecutó la consulta que muestra todas las teleseries y sus actores protagonistas junto con sus sueldos, obteniendo resultados correctos y sin duplicados.


-------------------------------------------------


# Conclusión

Durante el desarrollo aprendí a:

- Crear tablas y poblarlas con datos.

- Utilizar JOIN para cruzar información entre tablas.

- Diseñar un modelo entidad-relación con llaves primarias y foráneas.

- Identificar y corregir errores comunes en la carga y consulta de datos.

El proceso permitió consolidar el flujo completo del trabajo en SQL: 
diseño -> carga de datos -> consultas -> depuración de datos/errores -> resultados finales.






# Proyecto: SQL Llaves & Consultas
+ Karen Nevermann
! Full Stack JavaScript Trainee V2.0 
* Julio 2026 
