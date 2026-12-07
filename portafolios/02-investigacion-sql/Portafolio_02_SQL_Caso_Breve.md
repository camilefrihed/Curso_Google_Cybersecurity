# Portafolio 02 | Investigación de seguridad con SQL

**Camile Carrasco Soto** · Portafolio de ciberseguridad · Diciembre de 2026

![Portafolio 02](https://img.shields.io/badge/Portafolio%2002-SQL-B9E6D4)

[Versión PDF](Portafolio_02_SQL_Caso_Breve_Edicion.pdf) · [Informe con evidencias](Portafolio_SQL_Ciberseguridad.pdf)

## Índice

- [Introducción](#introducción)
- [Metodología](#metodología)
- [Resultados](#resultados)
- [Conclusión](#conclusión)
- [Alcance](#alcance)

## Introducción

En un laboratorio de Google Cybersecurity, analicé registros de autenticación y datos de empleados para identificar eventos que merecían revisión y detectar inconsistencias en el inventario de dispositivos. Trabajé con datos ficticios en MariaDB 10.11.19, usando las tablas `log_in_attempts` y `employees` de la base `organization`.

## Metodología

Inspeccioné el esquema con `SHOW TABLES` y `DESCRIBE`. Apliqué filtros con `AND`, `OR`, `NOT` y `LIKE`. Después agrupé los fallos por cuenta y comprobé cómo se representaban los identificadores ausentes en el inventario.

```sql
SELECT username, COUNT(*) AS intentos_fallidos
FROM log_in_attempts
WHERE success = FALSE
GROUP BY username
HAVING COUNT(*) >= 3
ORDER BY intentos_fallidos DESC;
```

## Resultados

| Hallazgo | Interpretación |
|---|---|
| 107 intentos fallidos en total, 19 después de las 18:00 | El filtro horario ayuda a priorizar la revisión. |
| 14 cuentas con tres o más fallos | Son candidatas a revisión. Conviene correlacionar los fallos con fechas, IP y accesos exitosos. |
| 15 dispositivos con el texto `'NULL'` y 0 con nulo SQL | Una auditoría que use únicamente `IS NULL` omitiría esos 15 registros. |

## Conclusión

Los filtros y agrupaciones permitieron priorizar registros de autenticación para revisión. La comparación entre nulos SQL y la cadena literal reveló 15 identificadores que una auditoría basada solo en `IS NULL` omitiría. El siguiente paso sería validar esos identificadores y revisar los fallos por cuenta dentro de una ventana temporal.

## Alcance

Laboratorio académico con datos ficticios y consultas de lectura. El umbral de fallos es exploratorio. El informe completo reúne las consultas y las capturas de ejecución.
