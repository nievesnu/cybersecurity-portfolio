# Hallazgos y reflexión: el curso frente a la actualidad (diciembre 2026)

> 🇬🇧 [English version](en/Findings.md)

## La idea central: encarecer el ataque
La seguridad no es una certeza, no puede ser absoluta. 
Es importante tenerlo en cuenta para poder marcar el objetivo, que atacar cueste tanto que no compense.

El curso presenta la computación cuántica como una amenaza para el cifrado actual. 
Es curioso lo actual que se ha vuelto esa idea esta última semana: el pasado 2 de diciembre de 2026, Amazon, Anthropic, Apple, Cloudflare, Google, Meta, Microsoft, OpenAI y Oracle publicaron un [comunicado conjunto](https://www.anthropic.com/news/joint-statement-post-quantum-cryptography) pidiendo migrar cuanto antes a los estándares poscuánticos del NIST.
El mismo día, la NSA, CISA y la Oficina del Director Nacional de Ciberseguridad publicaron [su propio comunicado](https://www.cisa.gov/news-events/news/joint-statement-recent-advances-cryptographic-and-cybersecurity-capabilities): los modelos de IA más avanzados han resuelto problemas matemáticos complejos que seguían abiertos, y eso tiene implicaciones para la criptografía. 
Su valoración actual es que no supone una amenaza inmediata y generalizada, pero piden actualizar las infraestructuras con rapidez.
Ese "no supone" significa que realmente no ha traspasado a tanta gente la estrategia de resolución de los problemas pero cuanto más avance el tiempo, más cerca estará la gente de "a pie" de encontrar el "prompt correcto" y utilizar los resultados.
Supone una seriedad implícita constatar la posible ruptura de cifrado ya que la IA se suma a un riesgo que ya conocíamos, el cuántico.

A grandes rasgos, la criptografía de clave pública se basa en operaciones fáciles en un sentido y muy difíciles en el inverso. En RSA, multiplicar dos primos grandes es fácil, pero factorizar el resultado no. Diffie-Hellman se apoya en otro problema, el logaritmo discreto. De ahí dependen firmas digitales, passkeys y buena parte de las conexiones seguras. Un ordenador cuántico suficientemente grande podría resolver ambos problemas.
La historia muestra que lo que parece seguro deja de serlo; el cifrado César, del que ROT13 es una variante, hoy se rompe a mano sin mucho esfuerzo, y Enigma, mucho más compleja, también se rompió. Cuanto más complejos son los cifrados, más potentes son también las formas de romperlos. Eso es un gran problema en una actualidad que basa toda su confidencialidad en cifrados.
Hablando de esto, un amigo y yo llegamos al punto de que es fácil intuir de un vistazo qué codificación o cifrado tiene un texto, de ahí a sacar la ingeniería inversa hay un trecho. Por eso funciona usar varias capas. Con los hashes es distinto: no se revierten. Las webs que "deshashean" comparan con valores ya calculados, y por eso importa la sal. La IA puede ayudar a reconocer patrones mucho más rápido.

Quiero aprender a hacer a mano inyecciones SQL y XSS, y a crear reglas en un SIEM que detecten eventos en los logs que yo necesite, por mucho que una IA lo pueda hacer por mí, porque creo que en este caso el aprendizaje vale más que el resultado.
Lo creo así en gran parte por lo que explica el curso, una IA puede explicar o reproducir a partir de un prompt pero entenderlo es lo que permite revisar lo que hace y defenderse de ataques apoyados en IA o dirigidos contra ella, como la inyección de prompts.
El acceso fácil al conocimiento ofensivo no es nuevo: antes eran páginas de información en Yahoo, después repositorios de exploits en GitHub, que siguen existiendo, y ahora la IA. Cambia la velocidad y la facilidad, y la defensa tiene que adaptarse.

El curso de Harvard es, casi en sí mismo, un roadmap real de aplicación de proyectos para ser blue team. 
Así voy a aplicar el curso en los proyectos que tengo pendientes. Todo sobre mis propios equipos, mi web o laboratorios autorizados.

| Bloque del curso | Qué voy a hacer | Dónde encaja | Entregable |
|---|---|---|---|
| Cuentas | Simular intentos de acceso fallidos contra mi propia máquina virtual y crear una alerta que los detecte | SOC en casa con Wazuh | Regla, captura de la alerta y explicación |
| Datos | Generar hashes de contraseñas de prueba, con y sin sal, y comparar cuánto aguantan con John the Ripper | Práctica de criptografía | Tabla de tiempos y conclusiones |
| Sistemas | Escanear mi laboratorio con Nmap, cerrar puertos innecesarios, configurar el firewall y volver a escanear | SOC en casa con Wazuh | Comparativa antes y después |
| Software | Reproducir XSS, inyección SQL y CSRF en OWASP Juice Shop en local y proponer la defensa de cada una | Informe de auditoría web y PortSwigger | Informe con hallazgos, riesgo y solución |
| Software | Elegir un CVE reciente y explicar su puntuación CVSS y EPSS y con qué prioridad lo parchearía | Blue team | Análisis de una página |
| Privacidad y web | Revisar las cabeceras de seguridad de mi web (HSTS, Content-Security-Policy, Referrer-Policy) y mejorarlas | Web propia | Resultado antes y después |

## Checklist

- [ ] Alerta de fuerza bruta en Wazuh
- [ ] Comparativa de hashes con y sin sal
- [ ] Escaneo y bastionado de mi laboratorio
- [ ] Auditoría de OWASP Juice Shop
- [ ] Análisis de un CVE
- [ ] Revisión de cabeceras de mi web
