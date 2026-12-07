# 4B | Investigación de seguridad con SQL

**Camile Carrasco Soto · Google Cybersecurity · Curso 4**

![SQL](https://img.shields.io/badge/SQL-MariaDB-0D9488)

[Portafolio PDF con evidencias](Portafolio_SQL_Ciberseguridad.pdf)

## Descripción
Análisis de autenticación e inventario en MariaDB 10.11.19, base ficticia `organization`. Consultas de solo lectura.

## Actividades oficiales

| Investigación | Registros |
|---|---:|
| Fallos después de las 18:00 | 19 |
| Accesos del 8 y 9 de mayo de 2022 | 75 |
| Accesos fuera de México | 144 |
| Marketing, oficinas Este | 7 |
| Finanzas y Ventas | 71 |
| Empleados fuera de TI | 161 |

```sql
SELECT * FROM log_in_attempts WHERE login_time > '18:00:00' AND success = FALSE;
SELECT * FROM log_in_attempts WHERE login_date = '2022-05-09' OR login_date = '2022-05-08';
SELECT * FROM log_in_attempts WHERE NOT country LIKE 'MEX%';
SELECT * FROM employees WHERE department = 'Marketing' AND office LIKE 'East%';
SELECT * FROM employees WHERE department = 'Finance' OR department = 'Sales';
SELECT * FROM employees WHERE NOT department = 'Information Technology';
```

## Investigaciones complementarias
```sql
SELECT COUNT(*) AS failed_after_hours FROM log_in_attempts WHERE login_time > '18:00:00' AND success = FALSE;
SELECT * FROM employees WHERE device_id IS NULL;
SELECT username, COUNT(*) AS failed_attempts FROM log_in_attempts WHERE success = FALSE GROUP BY username HAVING COUNT(*) >= 3 ORDER BY failed_attempts DESC;
SELECT country, COUNT(*) AS failed_attempts FROM log_in_attempts WHERE success = FALSE GROUP BY country ORDER BY failed_attempts DESC;
SELECT * FROM employees WHERE device_id = 'NULL';
```
- 107 intentos fallidos totales; 14 cuentas con al menos tres fallos.
- 15 identificadores contienen el texto `NULL`, frente a cero nulos SQL reales.
- Distribución consolidada manualmente: Estados Unidos 41, Canadá 38, México 28.
- Registros con texto NULL: Marketing 6, TI 4, Finanzas 3, Ventas 2.

## Conclusión y limitaciones
Validar asignaciones de equipos y normalizar datos mediante un proceso autorizado. Los filtros pueden solaparse; el umbral de tres fallos no tiene ventana temporal y no confirma ataques. No se modificaron datos. Puntuación 6/6 informada por la autora, sin captura de calificación.

**Competencias:** SQL, filtros lógicos, agregaciones, análisis de logs e integridad de datos.
