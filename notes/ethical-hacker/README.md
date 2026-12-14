# Hacker ético / Ethical Hacker (Cisco NetAcad)

> 🇬🇧 [English version](en/README.md)

Apuntes del curso **Ethical Hacker** de Cisco Networking Academy, centrado en seguridad ofensiva (pentesting). El curso usa una narrativa: trabajo como evaluadora de penetración junior en la empresa ficticia **Protego Security Solutions**, con **Alex** como mentor, y el cliente a lo largo del curso es el estudio de videojuegos **Pixel Paradise**.

- **Curso:** Ethical Hacker (Cisco NetAcad)
- **Enfoque:** seguridad ofensiva (equipo rojo), aplicable también a defensa (equipo azul)
- **Prácticas:** máquina virtual **Kali Linux** aislada (entorno *sandbox*)
- **Cuándo:** diciembre de 2026
- **Estado:** 🔄 en curso — **Módulo 1 superado** (cuestionario 88/100)

> **Nota de integridad y copyright:** estos apuntes son mis resúmenes propios de los conceptos del curso. No publico aquí el contenido textual de Cisco ni las preguntas de los cuestionarios evaluados con sus respuestas: los cuestionarios y laboratorios los hago yo en la plataforma y en mi VM de Kali.

## Mapa del curso

| # | Módulo | Objetivo |
|---|--------|----------|
| 1 | Introducción a la piratería ética y las pruebas de penetración | Explicar la importancia del hacking ético metodológico |
| 2 | Planificación y alcance de una evaluación | Crear los documentos previos de un pentest |
| 3 | Recopilación de información y análisis de vulnerabilidades | Reconocimiento y escaneo de vulnerabilidades |
| 4 | Ataques de ingeniería social | Explicar por qué tienen éxito |
| 5 | Explotación de redes cableadas e inalámbricas | — |
| 6 | Explotación de vulnerabilidades de aplicaciones | — |
| 7 | Seguridad en la nube, móviles e IoT | — |
| 8 | Técnicas posteriores a la explotación | — |
| 9 | Informes y comunicación | Redactar el informe de pentest |
| 10 | Herramientas y análisis de código | Clasificar herramientas por caso de uso |

## Módulo 1 — Introducción a la piratería ética y las pruebas de penetración

### 1.1 Qué es el hacking ético

- Un **hacker ético** actúa como atacante para evaluar la postura de seguridad de una red y reducir el riesgo. La diferencia con un atacante malicioso es la **intención** y, sobre todo, el **permiso**: ese permiso para atacar es el **alcance** (qué puedo y qué no puedo probar).
- Uso las mismas herramientas que un atacante, pero informo de los hallazgos al cliente y evito pruebas destructivas. Encontrar una vulnerabilidad y divulgarla de forma responsable al fabricante es ético; usarla o publicarla sin avisar, no.
- **Por qué se hacen pentests:** tener firewall, IPS, antimalware, VPN o WAF no basta; hay que comprobar que las defensas funcionan, y hacerlo de forma periódica porque la red —y con ella la superficie de ataque— cambia.

**Actores de amenaza:**

| Actor | Motivación |
|-------|------------|
| Crimen organizado | Dinero; muy financiado, usa las últimas técnicas (ransomware, robo de datos) |
| Hacktivistas | Ideología; roban y filtran datos para avergonzar al objetivo |
| Patrocinados por el estado | Ciberguerra y ciberespionaje entre naciones |
| Amenazas internas | Desde dentro: empleados engañados o maliciosos |

### 1.2 Metodologías de pentesting

Seguir una metodología evita salirse del alcance (*scope creep*), demuestra que los métodos son válidos y hace los resultados defendibles ante el cliente.

- **Tipos según el entorno:** infraestructura de red (switches, routers, firewalls, AAA, IPS), aplicaciones (incluida la base de datos), nube (modelo de responsabilidad compartida), física e ingeniería social.
- **Perspectiva según la información disponible:** entorno **desconocido** (caja negra, información mínima), **conocido** (caja blanca, diagramas, credenciales, código) y **parcialmente conocido** (caja gris, enfoque híbrido).
- **Marcos y estándares de referencia:** MITRE ATT&CK, OWASP WSTG (aplicaciones web), NIST SP 800-115, OSSTMM, PTES (7 fases) e ISSAF.

### 1.3 Montar el laboratorio

- Nunca practico en redes de clientes ni sin permiso: uso objetivos simulados y mi laboratorio propio.
- Distros de pentesting: **Kali Linux**, **Parrot OS**, **BlackArch**. Virtualización: **VirtualBox** o **VMware**/UTM.
- Un buen laboratorio es: red cerrada, virtualizado (con instantáneas para recuperar), realista, monitorizado, con hardware suficiente, varios sistemas operativos, herramientas duplicadas (validar un hallazgo con otra herramienta) y objetivos vulnerables de práctica.
- La VM del curso es una versión de **WebSploit Labs** (Omar Santos).

### Laboratorio — Investigación de carreras en PenTesting

Búsqueda de ofertas reales de pentester junior y análisis de requisitos. Conclusiones de mi investigación (diciembre de 2026, mercado español y remoto):

- Las ofertas se concentran en **Madrid** (algo en Barcelona y Málaga), con cada vez más puestos **híbridos o 100 % remotos**.
- Deberes más comunes: pentest de aplicaciones web, APIs, redes e infraestructura, análisis de vulnerabilidades y **redacción de informes**.
- Certificaciones que más se repiten: **OSCP** (la más pedida), CEH, eJPT, PNPT, CompTIA PenTest+ y Security+, GPEN; para perfiles sénior, OSCE/OSEP/CRTO/CREST.
- Mi ruta de entrada realista: **eJPT → PNPT/PenTest+ → OSCP**, con mucha práctica en Hack The Box y TryHackMe y buen nivel de inglés.

---

*Iré añadiendo los módulos siguientes a medida que los complete.*
