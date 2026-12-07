# Investigación de seguridad con SQL

**Camile Carrasco Soto | Portafolio de ciberseguridad | Diciembre 2026**

[English](README.md) · [Portafolio PDF](portafolios/02-investigacion-sql/Portafolio_SQL_Ciberseguridad.pdf) · [Consultas SQL](portafolios/02-investigacion-sql/security_investigation.sql)

![SQL](https://img.shields.io/badge/SQL-MariaDB-0D9488) ![Security](https://img.shields.io/badge/Cybersecurity-Log%20Analysis-0D9488)

## Descripción
Proyecto académico del certificado Google Cybersecurity (Coursera). Análisis de registros de autenticación e inventario de activos en MariaDB 10.11.19, base `organization`, con datos ficticios. Se utilizaron las tablas `employees` y `log_in_attempts` sin modificar registros.

## Resultados de las seis actividades oficiales

| Investigación | Registros |
|---|---:|
| Fallos después de las 18:00 | 19 |
| Accesos del 8 y 9 de mayo de 2022 | 75 |
| Accesos fuera de México | 144 |
| Marketing, oficinas Este | 7 |
| Finanzas y Ventas | 71 |
| Empleados fuera de TI | 161 |

## Investigaciones complementarias
- 107 intentos fallidos totales; 14 cuentas con tres o más fallos.
- 15 identificadores de dispositivo contienen la cadena `NULL`; ningún valor nulo SQL real.
- Distribución de inconsistencias: Marketing 6, TI 4, Finanzas 3, Ventas 2.
- Distribución de fallos consolidada manualmente: Estados Unidos 41, Canadá 38, México 28.

## Hallazgo de integridad de datos
```sql
SELECT * FROM employees WHERE device_id IS NULL;
SELECT * FROM employees WHERE device_id = 'NULL';
```
La primera consulta devuelve cero filas y la segunda 15. Esta diferencia puede afectar auditorías automatizadas de inventario. Se recomienda validar asignaciones y normalizar los datos mediante un proceso autorizado.

## Competencias
SQL, MariaDB, Linux, filtros AND/OR/NOT/LIKE, COUNT, GROUP BY, HAVING, análisis de autenticación, calidad de datos y documentación técnica.

## Alcance y limitaciones
Los filtros pueden solaparse. El umbral de tres fallos es exploratorio y no incluye una ventana temporal. No se confirmó ningún ataque ni se modificaron registros. La puntuación 6/6 fue informada por la autora, sin captura de calificación. Las evidencias de ejecución están en el PDF.
