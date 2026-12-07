# 4A | Gestión de permisos de archivos en Linux

**Camile Carrasco Soto · Google Cybersecurity · Curso 4**

![Linux](https://img.shields.io/badge/Linux-Access%20Control-0D9488)

## Descripción
Actividad académica de revisión y gestión de permisos de archivos y directorios del equipo de investigación, aplicando el principio de mínimo privilegio.

## Inspección
```bash
cd /home/researcher2/projects
ls -l
ls -la
```
`ls -la` incluye archivos ocultos. Una cadena como `-rw-r-----` indica archivo regular, lectura y escritura para el propietario, lectura para el grupo y ningún permiso para otros.

## Cambios documentados
```bash
chmod o-w project_k.txt
chmod g-rw project_m.txt
ls -l
chmod 440 .project_x.txt
ls -l .project_x.txt
chmod 700 drafts
```
| Objetivo | Acción |
|---|---|
| project_k.txt | Retirar escritura a otros |
| project_m.txt | Retirar lectura y escritura al grupo |
| .project_x.txt | Lectura para propietario y grupo; sin acceso para otros |
| drafts | Acceso exclusivo del propietario mediante modo 700 |

## Conclusión
La revisión de permisos permite reducir accesos no autorizados y proteger la confidencialidad e integridad de los archivos. Los comandos anteriores se documentaron en el portafolio original de Linux; este resumen no constituye una nueva ejecución ni verifica permisos adicionales.

**Competencias:** Bash, chmod, permisos Unix, control de acceso y mínimo privilegio.
