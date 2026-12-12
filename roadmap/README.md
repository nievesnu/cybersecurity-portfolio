# Roadmap de ciberseguridad

> 🇬🇧 [English version](en/README.md)

Hoja de ruta orientativa para seguir aprendiendo con proyectos prácticos y documentados.

**Punto de partida:** fundamentos trabajados en TryHackMe. El siguiente paso es practicar en máquinas reales y montar mi propio laboratorio.

**Objetivos:** terminar y documentar 3 proyectos, publicar write-ups y preparar la certificación eJPT.

---

## Etapa 1: detección con trampas digitales

- [x] [**Proyecto 1, Canarytokens**](../projects/canarytokens/README.md): documento, URL y web clonada que avisan cuando alguien las toca
- [x] Completar el write-up con resultados y capturas
- [ ] Cisco Ethical Hacker (NetAcad, 70 h, 34 labs) → Certificado de Cisco en Hacking Ético

## Etapa 2: pentesting en máquinas reales

- [ ] Escalada de privilegios en Linux
- [ ] Hack The Box: máquinas Easy
- [ ] Hack The Box: máquinas retiradas con write-up
- [ ] HTB Academy: introducción a Active Directory

## Etapa 3: seguridad web

- [ ] Burp Suite
- [ ] [PortSwigger](../projects/portswigger/README.md): SQL injection, XSS y autenticación
  - [x] [Apuntes de SQL injection](../projects/portswigger/sql-injection/README.md): detección, tipos de ataque, prevención y ruta de labs
  - [x] [Lab 1: SQL injection en la cláusula WHERE para obtener datos ocultos](../projects/portswigger/sql-injection/lab1/README.md)
  - [x] [Lab 2: SQL injection que permite saltarse el login](../projects/portswigger/sql-injection/lab2/README.md)
  - [x] [Lab 3: SQL injection para consultar el tipo y la versión de la base de datos en Oracle](../projects/portswigger/sql-injection/lab3/README.md)
  - [ ] Resto de labs de SQL injection: UNION, el resto de examinar la base de datos y blind (nivel Practitioner, con Burp Suite)
  - [x] [Apuntes de XSS](../projects/portswigger/xss/README.md): tipos, cómo encontrarlo, prevención y ruta de labs
  - [ ] [Labs de XSS](../projects/portswigger/xss/labs/README.md)
  - [x] [Apuntes de autenticación](../projects/portswigger/authentication/README.md): factores, dónde buscar fallos, cómo protegerse y ruta de labs
  - [ ] [Labs de autenticación](../projects/portswigger/authentication/labs/README.md)
- [ ] **Proyecto 2, informe de auditoría:** OWASP Juice Shop en local, con resumen ejecutivo, hallazgos, riesgo y solución

## Etapa 4: blue team

- [ ] Formación de analista SOC (después de Cisco)
- [ ] **Proyecto 3, SOC en casa:** servidor y agente de Wazuh en máquinas virtuales, alertas propias y ataques simulados contra mi laboratorio
- [ ] Write-up del laboratorio

## Ampliaciones

- PortSwigger: control de acceso, path traversal, command injection y SSRF
- LetsDefend: casos de blue team
- [IBM SkillsBuild: Getting Started with Data](https://www.credly.com/org/ibm-skillsbuild/badge/getting-started-with-data) (3 h, gratis): fundamentos de análisis de datos, útil para analizar alertas en el SOC
- T-Pot (honeypot) conectado a Wazuh
- Herramientas SOC: Sigma, Suricata, MISP y osquery

## Certificaciones objetivo

1. **Certificado de Cisco en Hacking Ético** (Cisco NetAcad)
2. **eJPT** (INE Security): certificación de entrada, práctica
3. **PNPT** (TCM Security): añade Active Directory, OSINT e informe
4. **OSCP+** (OffSec): objetivo a largo plazo

## Recursos

- [CS50 Cybersecurity (Harvard)](../notes/cs50-cybersecurity/) ✅
- [Ethical Hacking en 15 h (freeCodeCamp)](https://youtu.be/3Kq1MIfTWCE) (opcional)
- Cisco Ethical Hacker (NetAcad)
- [Formación de analista SOC](https://youtu.be/56NDgBOSpUg)
- [Linux privilege escalation (The Cyber Mentor)](https://youtu.be/ZTnwg3qCdVM)
- [Web app pentesting con Burp Suite](https://youtu.be/rae9ZKEeKms)
- [TryHackMe Pre Security](https://tryhackme.com/path/outline/presecurity) ✅
- [Hack The Box](https://www.hackthebox.com/) · [HTB Academy](https://academy.hackthebox.com/)
- [PortSwigger Web Security Academy](https://portswigger.net/web-security)
- [LetsDefend](https://letsdefend.io)
- [Canarytokens](https://github.com/thinkst/canarytokens) · [Wazuh](https://github.com/wazuh/wazuh) · [OWASP Juice Shop](https://github.com/juice-shop/juice-shop) · [T-Pot](https://github.com/telekom-security/tpotce)

## Ideas de proyectos futuros

- Monitor de amenazas en tiempo real (backend en Go y WebSockets)
- Emulador de HSM por software

## Ética

Solo ataco mis propias máquinas o laboratorios autorizados, y solo publico write-ups de máquinas retiradas, sin flags.
