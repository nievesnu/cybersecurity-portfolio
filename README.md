# Cybersecurity Portfolio

> 🇬🇧 [English version](en/README.md)

> **English summary:** Cybersecurity portfolio of Nieves Núñez, Computer Engineering graduate (UCM). It collects hands-on projects, write-ups and study notes, currently focused on pentesting (Hack The Box, PortSwigger) and blue team work (a home SOC with Wazuh), with the eJPT certification as the next goal. Content is written in Spanish.

Portfolio de ciberseguridad de **Nieves Núñez**, graduada en Ingeniería Informática (UCM). Aquí reúno mis proyectos prácticos, write-ups y apuntes, y enlazo los repositorios donde está cada parte.

**Enfoque actual:** pentesting en máquinas reales (Hack The Box, PortSwigger) y blue team (SOC con Wazuh). Próximo objetivo: certificación **eJPT**.

## Repositorios

| Repositorio | Contenido |
|---|---|
| [tryhackme-writeups](https://github.com/nievesnu/tryhackme-writeups) | Write-ups de TryHackMe: Pre Security, Cyber Security 101 y retos OSINT/CTF (flags ocultas) |
| [overthewire-bandit](https://github.com/nievesnu/overthewire-bandit) | Write-ups de OverTheWire Bandit: línea de comandos de Linux, SSH y manejo de ficheros |
| [a-dark-room-security-analysis](https://github.com/nievesnu/a-dark-room-security-analysis) | Análisis de seguridad client-side del juego web *A Dark Room*: ingeniería inversa, manipulación del estado y abuso de lógica |
| [cisco-netacad-cybersecurity](https://github.com/nievesnu/cisco-netacad-cybersecurity) | Cisco NetAcad: Introduction to Cybersecurity (certificado) y Endpoint Security |
| [microsoft-sc900-notes](https://github.com/nievesnu/microsoft-sc900-notes) | Apuntes de Microsoft SC-900: seguridad, cumplimiento e identidad, Zero Trust y GRC |

## Proyectos

Proyectos prácticos en curso (diciembre 2026). Cada uno tendrá su write-up con capturas cuando esté terminado.

- [x] **[Trampas digitales con Canarytokens](projects/canarytokens/README.md):** detectar intrusos con documentos, URLs y credenciales trampa
- [ ] **[Labs de PortSwigger Web Security Academy](projects/portswigger/README.md):** write-ups de SQL injection (3 labs resueltos: datos ocultos, bypass del login y versión de la base de datos en Oracle) y apuntes de SQL injection, XSS y autenticación
- [ ] **Informe de auditoría web modelo:** auditoría de OWASP Juice Shop con resumen ejecutivo, hallazgos, riesgo y solución
- [ ] **SOC en casa con Wazuh:** servidor y agente en máquinas virtuales, alertas y ataques simulados contra mi propio laboratorio
- [ ] **Write-ups de Hack The Box:** máquinas Medium retiradas

## Formación y certificaciones

### Ciberseguridad

| Curso | Entidad | Estado |
|---|---|---|
| [Introduction to Cybersecurity](https://github.com/nievesnu/cisco-netacad-cybersecurity) | Cisco NetAcad | ✅ Certificado |
| [Hacker ético (Ethical Hacker)](notes/ethical-hacker/README.md) | Cisco NetAcad | 🔄 En curso (Módulo 1) |
| [SC-900: Security, Compliance and Identity Fundamentals](https://github.com/nievesnu/microsoft-sc900-notes) | Microsoft Learn | 📝 Formación y apuntes |
| [CS50 Cybersecurity](notes/cs50-cybersecurity/README.md) | Harvard | ✅ Completado |
| [Pre Security](https://github.com/nievesnu/tryhackme-writeups) | TryHackMe | ✅ Completado |

### IA y datos

| Curso | Entidad | Estado |
|---|---|---|
| [Claude 101](https://academy.claude.com/badges/1f6fbfbf-aea4-4ed2-beb7-34acdd08264e) | Anthropic Academy | ✅ Insignia (5 dic 2026) |
| [Claude Code 101](https://academy.claude.com/badges/4bdb650f-09e5-461f-8bc6-80dba272f38f) | Anthropic Academy | ✅ Insignia (10 dic 2026) |
| [Building effective human-agent teams (beta)](https://academy.claude.com/badges/0c1cce75-d8c1-4819-ae03-6bb49afe53c1) | Anthropic Academy | ✅ Insignia (10 dic 2026) |
| [AI Fluency: Framework and foundations](https://academy.claude.com/badges/de297b4b-62b8-448c-b9e6-9d5f7ffe7e37) | Anthropic Academy | ✅ Insignia (14 dic 2026) |
| [Claude Code in Action](https://academy.claude.com/badges/7f613fd2-5142-4344-b071-ce744df3f570) | Anthropic Academy | ✅ Insignia (14 dic 2026) |
| [Getting Started with Data](https://www.credly.com/org/ibm-skillsbuild/badge/getting-started-with-data) | IBM SkillsBuild | ⏳ Pendiente |
| [Fundamentals of generative AI](notes/fundamentals-generative-ai/README.md) | Microsoft Learn | ✅ [Logro](https://learn.microsoft.com/api/achievements/share/es-es/NievesNez-5711/FP75YBCX?sharingId=A45009EBB7C60B27) (14 dic 2026) |

Insignias de Anthropic Academy (cada una enlaza a su página de verificación en la tabla):

<img src="img/insignias-anthropic-academy.png" width="600" alt="Insignias de Anthropic Academy: Claude 101, Claude Code 101, Building effective human-agent teams, AI Fluency y Claude Code in Action">

## En este repositorio

```
cybersecurity-portfolio/
├── README.md
├── LICENSE
├── en/                  # Versión en inglés de este README
├── img/                 # Imágenes del README (insignias)
├── notes/
│   ├── cs50-cybersecurity/  # Apuntes y reflexión del curso CS50 Cybersecurity (Harvard)
│   ├── ethical-hacker/      # Apuntes del curso Ethical Hacker (Cisco NetAcad)
│   └── fundamentals-generative-ai/  # Apuntes del módulo de IA generativa y agentes (Microsoft Learn)
├── projects/
│   ├── canarytokens/     # Proyecto 1: trampas digitales
│   └── portswigger/      # Labs de PortSwigger y apuntes de SQL injection, XSS y autenticación
├── roadmap/
│   └── README.md        # Plan de aprendizaje (diciembre 2026 → enero 2027)
└── tools/
    ├── ciberseguridad.sh # Script de instalación de herramientas
    └── tools.md          # Herramientas por categoría
```

Cada carpeta tiene una subcarpeta `en/` con la versión en inglés de sus documentos (los write-ups de los labs están solo en español).

- [**notes/**](notes/): apuntes de cursos: [CS50 Cybersecurity](notes/cs50-cybersecurity/README.md) (con transcripción resumida y reflexión propia), [Ethical Hacker](notes/ethical-hacker/README.md) (Cisco NetAcad) y [Fundamentals of generative AI](notes/fundamentals-generative-ai/README.md).
- [**projects/**](projects/): proyectos prácticos con su write-up, y los [labs de PortSwigger](projects/portswigger/README.md) con su progreso.
- [**roadmap/**](roadmap/README.md): hoja de ruta orientativa con objetivos, proyectos, certificaciones y recursos.
- [**tools/**](tools/): script para instalar mi entorno de herramientas de ciberseguridad y su documentación.

## Ética

- Solo publico write-ups de máquinas y retos **retirados** o cuyas normas permiten publicarlos, sin flags.
- Solo ataco **mis propias máquinas o laboratorios autorizados**.

## Contacto

- Email: [nievesnunez99@gmail.com](mailto:nievesnunez99@gmail.com)
- GitHub: [@nievesnu](https://github.com/nievesnu)

## Licencia

- Textos, apuntes, write-ups e imágenes: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/deed.es). Puedes reutilizarlos citando la fuente.
- Código ([`tools/ciberseguridad.sh`](tools/ciberseguridad.sh)): [MIT](tools/LICENSE).

Más detalle en [LICENSE](LICENSE).
