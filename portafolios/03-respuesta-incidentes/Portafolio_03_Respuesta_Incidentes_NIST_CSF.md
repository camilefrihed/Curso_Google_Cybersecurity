# Portafolio 03 | Respuesta a incidentes con NIST CSF

**Camile Carrasco Soto** · Ciberseguridad · Diciembre de 2026  
**Google Cybersecurity · Coursera** · Caso académico simulado

[Versión PDF](Portafolio_03_Respuesta_Incidentes_NIST_CSF.pdf)

## Índice

- [Introducción](#introducción)
- [Resumen del incidente](#resumen-del-incidente)
- [Aplicación del NIST CSF](#aplicación-del-nist-csf)
- [Conclusión](#conclusión)

## Introducción

Este informe analiza una interrupción de red en una empresa multimedia ficticia y propone cómo reforzar su respuesta. Aplica las cinco funciones que pide el ejercicio: Identificar, Proteger, Detectar, Responder y Recuperar.

## Resumen del incidente

La red interna quedó indisponible durante dos horas tras una avalancha de paquetes ICMP entrantes. El tráfico legítimo dejó de acceder a los recursos de red. La investigación del caso atribuyó la interrupción a un cortafuegos sin la configuración necesaria para controlar ese tráfico. Para contener el incidente, el equipo bloqueó temporalmente el ICMP entrante, detuvo los servicios no críticos y restableció los críticos.

**Clasificación:** denegación de servicio (DoS) por inundación ICMP. El ejemplar usa la etiqueta DDoS, pero el escenario no aporta telemetría que confirme múltiples orígenes. El impacto documentado es de disponibilidad. El material no aporta evidencia de pérdida, alteración o exposición de datos.

## Aplicación del NIST CSF

### Identificar

Inventariar los servicios afectados, sus dependencias y responsables. Revisar la configuración del cortafuegos perimetral y los registros de red para delimitar el impacto y reconstruir la cronología. Clasificar los servicios por criticidad para priorizar su recuperación.

### Proteger

El caso informa que se aplicó un límite de tasa para ICMP entrante y se incorporó un IDS/IPS para filtrar tráfico sospechoso. Como seguimiento, revisar y documentar las reglas del cortafuegos, probar que el control conserva el ICMP legítimo necesario y registrar quién aprueba cada cambio.

### Detectar

El equipo habilitó verificación de direcciones IP de origen en el cortafuegos e incorporó monitoreo de red. Para mejorar la detección, combinar alertas por aumento anómalo de ICMP con saturación del enlace y fallos de disponibilidad. Correlacionar los registros del cortafuegos con las alertas del IDS/IPS para distinguir un incidente de un pico legítimo.

### Responder

Activar el procedimiento de incidentes y asignar un responsable de coordinación. Aplicar contención temporal en el perímetro, preservar registros y documentar las decisiones y su hora. Si la saturación persiste, escalar al proveedor de conectividad y comunicar a operaciones el alcance y las prioridades de restablecimiento.

### Recuperar

Restablecer los servicios por criticidad. Antes de reactivar los no críticos, verificar que los servicios prioritarios sean accesibles desde la red interna y que el enlace se mantenga estable. Vigilar la recurrencia tras el restablecimiento, registrar el tiempo de interrupción y actualizar el procedimiento con los hallazgos.

## Conclusión

La interrupción puso de relieve una brecha en el control del tráfico de entrada. Las prioridades son validar las reglas del cortafuegos, correlacionar alertas con la disponibilidad real y probar el orden de recuperación. Medir el tiempo de detección, el tiempo de contención y el tiempo de restablecimiento permitiría evaluar si las mejoras funcionan en futuros ejercicios.

**Fuente:** escenario «Utilizar el marco de Ciberseguridad del NIST para responder a un Incidente de Seguridad», Google Cybersecurity, Coursera. Las medidas de seguimiento son propuestas para el ejercicio.
