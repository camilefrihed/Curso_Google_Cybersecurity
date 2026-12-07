# Portafolio de ciberseguridad

**Camile Carrasco Soto** · Análisis de seguridad, Linux y respuesta a incidentes

Proyectos prácticos del programa **Google Cybersecurity** en Coursera. Cada caso documenta el escenario, el análisis y las decisiones de seguridad que se desprenden de los hallazgos.

![Ciberseguridad defensiva](https://img.shields.io/badge/Ciberseguridad-defensiva-B9E6D4)
![SQL](https://img.shields.io/badge/SQL-MariaDB-B9E6D4)
![Respuesta a incidentes](https://img.shields.io/badge/Respuesta%20a%20incidentes-NIST%20CSF-B9E6D4)

[Ver informe SQL en inglés](#sql-security-investigation)

## Proyectos

| Proyecto | Qué muestra | Documentos |
| --- | --- | --- |
| **03 · Respuesta a incidentes con NIST CSF** | Análisis de un caso simulado de indisponibilidad de red y propuesta de protección, detección, respuesta y recuperación. | [Leer caso](portafolios/03-respuesta-incidentes/Portafolio_03_Respuesta_Incidentes_NIST_CSF.md) · [PDF](portafolios/03-respuesta-incidentes/Portafolio_03_Respuesta_Incidentes_NIST_CSF.pdf) |
| **02 · Investigación de seguridad con SQL** | Análisis de autenticaciones fallidas e identificación de valores inconsistentes en el inventario de dispositivos. | [Leer caso](portafolios/02-investigacion-sql/Portafolio_02_SQL_Caso_Breve.md) · [PDF](portafolios/02-investigacion-sql/Portafolio_02_SQL_Caso_Breve_Edicion.pdf) |
| **01 · Declaración profesional** | Perfil, fortalezas y enfoque ético en seguridad de la información y desarrollo de software. | [Leer perfil](portafolios/01-declaracion/Portafolio_01_Declaracion_Profesional.md) · [PDF](portafolios/01-declaracion/Portafolio_01_Declaracion_Profesional.pdf) |

## Evidencia técnica

- **Linux** · [Gestión de permisos de archivos y directorios](laboratorios/linux/4A_Linux_File_Permissions.md).
- **SQL** · [Consultas comentadas](portafolios/02-investigacion-sql/4B_SQL_Security_Queries.md) · [Script SQL](portafolios/02-investigacion-sql/security_investigation.sql) · [Informe completo con capturas](portafolios/02-investigacion-sql/Portafolio_SQL_Ciberseguridad.pdf).

Los casos técnicos corresponden a ejercicios de formación con escenarios o datos ficticios.

---

## SQL Security Investigation

**Camile Carrasco Soto | Cybersecurity Portfolio | December 2026**

[Español](README_ES.md) · [PDF report](portafolios/02-investigacion-sql/Portafolio_SQL_Ciberseguridad.pdf) · [SQL queries](portafolios/02-investigacion-sql/security_investigation.sql)

![SQL](https://img.shields.io/badge/SQL-MariaDB-0D9488) ![Security](https://img.shields.io/badge/Cybersecurity-Log%20Analysis-0D9488)

### Overview
Academic project from the Google Cybersecurity Certificate (Coursera). Authentication log analysis and asset inventory review using MariaDB 10.11.19 and the fictional `organization` database. The `employees` and `log_in_attempts` tables were queried without modifying records.

### Official lab tasks

| Investigation | Records |
|---|---:|
| Failed logins after 18:00 | 19 |
| Login attempts on May 8 and 9, 2022 | 75 |
| Login attempts outside Mexico | 144 |
| Marketing employees in East offices | 7 |
| Finance and Sales employees | 71 |
| Employees outside IT | 161 |

### Additional investigations
- 107 failed login attempts; 14 accounts with at least three failures.
- 15 device identifiers contain the literal string `NULL`; no actual SQL nulls were returned.
- Affected records: Marketing 6, IT 4, Finance 3, Sales 2.
- Manually consolidated failed logins: United States 41, Canada 38, Mexico 28.

### Data integrity finding
```sql
SELECT * FROM employees WHERE device_id IS NULL;
SELECT * FROM employees WHERE device_id = 'NULL';
```
The first query returned zero rows and the second returned 15. This discrepancy may affect automated asset audits. Validate device assignments and normalize data through an authorized process.

### Skills
SQL, MariaDB, Linux, AND/OR/NOT/LIKE filters, COUNT, GROUP BY, HAVING, authentication analysis, data quality and technical documentation.

### Scope and limitations
Filters may overlap. The three-failure threshold is exploratory and has no time window. No attack was confirmed and no records were modified. The 6/6 lab score is author-reported, without a score screenshot. Execution evidence is included in the PDF report.
