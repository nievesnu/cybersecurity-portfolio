# CS50 Cybersecurity (Harvard) – Apuntes

- **Vídeo:** [CS50 Cybersecurity – Full Course](https://www.youtube.com/watch?v=9HOpanT0GRs)
- **Profesor:** David Malan (Harvard)
- **Duración:** 7 h 44 min, en 5 bloques

La idea que se repite en todo el curso es que **la seguridad nunca es absoluta**. El objetivo es que atacar salga más caro y más arriesgado, y casi siempre a costa de algo de comodidad (seguridad frente a usabilidad).

## Índice

1. [Introducción](#000--311--introducción)
2. [Proteger las cuentas](#311--11618--proteger-las-cuentas)
3. [Proteger los datos](#11618--31140--proteger-los-datos)
4. [Proteger los sistemas](#31140--42848--proteger-los-sistemas)
5. [Proteger el software](#42848--62614--proteger-el-software)
6. [Proteger la privacidad](#62614--final--proteger-la-privacidad)

---

## 0:00 – 3:11 · Introducción
- Presenta el curso. Tú tienes que tenerlo todo cerrado y el atacante solo necesita encontrar un fallo. Por eso no basta con prevenir: también hay que **detectar** (auditar y vigilar), y la IA puede ayudar en eso.
- Si subes lo bastante el coste para el atacante, igual se va a por otro.

## 3:11 – 1:16:18 · Proteger las cuentas
- **3:11** Usa la llave de casa como ejemplo para separar dos ideas: **autenticación** (demostrar quién eres) y **autorización** (a qué tienes acceso). El nombre de usuario puede ser público, la contraseña no.
- **6:00** Dos ataques: **diccionario** (probar palabras reales) y **fuerza bruta** (probarlo todo).
- **9:00–21:00** Demo en directo con Python (`crack.py`), pidiendo respuestas al público:
  - Un PIN de 4 dígitos tiene 10.000 combinaciones y se rompe en milisegundos.
  - Con 4 letras (mayúsculas y minúsculas) son unos 7 millones, unos segundos.
  - Con 4 caracteres de 94 posibles son unos 78 millones. Aquí se ríe de cómo lo muestran las películas de Hollywood.
  - Con 8 caracteres son unos 6.000 billones (6 cuatrillones en inglés). Conclusión: lo que importa es la longitud.
- **21:00** Preguntas del público: biometría, y por qué hay sistemas que siguen usando PIN de 4 dígitos (por usabilidad).
- **24:00–36:00** Recomendaciones del **NIST**, el organismo de estándares de EE. UU.:
  - Mínimo 8 caracteres, y los sitios deberían aceptar hasta 64 (mejor una frase larga que algo raro y corto).
  - Bloquear contraseñas filtradas, palabras de diccionario, secuencias tipo "1234" o "aaaa", y cosas como "gmailpassword".
  - Sin pistas ni preguntas de seguridad ("¿cómo se llamaba tu primera mascota?").
  - **No obligar a cambiar la contraseña cada X meses**, porque la gente acaba poniendo password1, password2…
  - Limitar los intentos fallidos, como el bloqueo del iPhone tras 10 errores.
- **38:00** **2FA/MFA**: los factores son algo que sabes, algo que tienes y algo que eres. Explica las contraseñas de un solo uso (OTP) y los llaveros físicos. **El SMS es más débil que una app de autenticación**, por el *SIM swapping* (convencer a tu operadora de que pase tu número a otra SIM).
- **45:00** **Keyloggers** y otro malware. Consejo: no inicies sesión en ordenadores ajenos.
- **48:00** **Credential stuffing**: probar en otros sitios contraseñas filtradas de uno. Por eso no hay que reutilizarlas.
- **50:00** **Ingeniería social**: pide al público que escriba una contraseña en un papel, y muchos lo hacen. Esa es la lección.
- **53:00** **Phishing**: correos y webs falsas, posts de "¿cuál era tu canción favorita de pequeño?", y fijarse en la URL antes de hacer clic.
- **58:00** Ataque de **intermediario** (*machine-in-the-middle*), solo presentado por encima.
- **1:00:00** Soluciones:
  - **Inicio de sesión único** (SSO, el "Entrar con Google").
  - **Gestores de contraseñas** (1:05): las generan, las guardan y solo las rellenan en el dominio auténtico. Recomienda los que trae el sistema (llavero de iCloud, Google, Microsoft).
- **1:12** Pregunta sobre clonación de voz con IA: desactiva la verificación por voz del banco.
- **1:15** Presenta las **passkeys** (claves de acceso), que vuelven a salir más tarde.

## 1:16:18 – 3:11:40 · Proteger los datos
- **1:18–1:30** Por qué los sitios no deben guardar contraseñas tal cual, sino como **hash** (con ejemplos de frutas: apple, banana, cherry…).
- **1:30** **Tablas arcoíris** (hashes precalculados). Si dos usuarios tienen la misma contraseña les sale el mismo hash, y eso se arregla con **sal (salting)**.
- **1:42** "No inventes tu propia criptografía."
- **1:45–1:54** Cuántos hashes distintos hay, qué hacer si una web te manda tu contraseña olvidada en texto plano (mala señal), responsabilidad de las empresas tras una filtración, la familia **SHA-2/SHA-3**, y por qué un hash no se puede revertir.
- **1:57** **Códigos frente a cifrados**: libros de códigos, el anillo decodificador de *A Christmas Story*, Enigma.
- **2:03–2:12** Claves, el **cifrado César** y un reto: descifrar un mensaje. La solución sale hacia el 2:12.
- **2:15** Los algoritmos son públicos y el secreto está en la clave.
- **2:21** El problema de la **clave simétrica** (¿cómo compartes el secreto la primera vez?) lleva a la **clave pública/privada**. Explica **RSA** (2:27) y **Diffie-Hellman** (2:30), con matemáticas sencillas.
- **2:33–2:42** **Firmas digitales**: se firma con la clave privada y se verifica con la pública. Hash (una sola dirección) frente a cifrado (reversible).
- **2:45** **Cómo funcionan las passkeys** por dentro: la web te manda un reto y tu dispositivo lo firma.
- **2:51** Cifrado en tránsito frente a **cifrado de extremo a extremo** (el ejemplo de Alice, Bob y Eve, que escucha).
- **2:57** Borrar un archivo no lo borra de verdad. Borrado seguro, **cifrado del disco completo** (en reposo) y el desgaste de los SSD.
- **3:09** **Computación cuántica**: qubits y la amenaza que suponen para el cifrado actual.

## 3:11:40 – 4:28:48 · Proteger los sistemas
- **3:12** **Wi-Fi** abierta frente a protegida (WPA).
- **3:15–3:30** **HTTP frente a HTTPS**: la operadora o el hotel pueden inyectar anuncios en las páginas. Explica cómo es una petición HTTP por dentro (con la metáfora del sobre), las direcciones IP y las **cookies de sesión** (como el sello en la mano de una discoteca).
- **3:33** **Certificados** y autoridades certificadoras.
- **3:36–3:45** Ataque **SSL stripping** con el dominio parecido "examp1e.com" (con un 1 en vez de la l). La defensa en el servidor es la cabecera **HSTS**.
- **3:48** Operadoras que inyectan cosas en tu tráfico.
- **3:51** **VPN** (oculta tu IP) y **SSH** (demo conectándose a un servidor de Stanford).
- **3:57** **Puertos** (22, 80, 443…) y **pruebas de penetración** o hacking ético (4:00).
- **4:03–4:15** **Firewalls**, inspección profunda de paquetes y **proxies**. Cómo una empresa o universidad puede ver tu HTTPS si instala su propio certificado en tu equipo.
- **4:15–4:28** **Malware**: virus, gusanos, botnets y **ataques de denegación de servicio (DoS/DDoS)**. Antivirus, actualizaciones automáticas y **ataques de día cero**.

## 4:28:48 – 6:26:14 · Proteger el software
- **4:30** Mini introducción a **HTML** (etiquetas y enlaces) y **phishing con enlaces** (el texto dice harvard.edu pero el enlace lleva a yale.edu).
- **4:42–5:00** **XSS (cross-site scripting)**: ejemplo con la búsqueda de "cats" en Google, inyectando `<script>alert('attack')</script>`. Variantes reflejada (4:48, URL con caracteres codificados con %) y almacenada (4:57, en un email).
  - La defensa es **escapar los caracteres** (`&lt;` y compañía) y la cabecera **Content-Security-Policy** (5:03).
- **5:09–5:30** **Inyección SQL**: un `'; DELETE FROM users; --` que borra la tabla de usuarios y el clásico `' OR '1'='1` para entrar sin contraseña. La defensa son las **consultas preparadas**. Al final (5:30) menciona la inyección de comandos con `system`/`eval`.
- **5:33–5:41** **Nunca te fíes de la validación en el navegador**: atributos como `disabled` o `required` se quitan en un momento. Siempre hay que validar también en el servidor.
- **5:42–5:57** **CSRF**: un botón de "Comprar ya" de Amazon que se dispara desde una etiqueta `<img>` o un formulario que se envía solo con JavaScript. La defensa son los **tokens CSRF**. Recomienda **OWASP**.
- **5:58** Pausa, y después:
  - **6:00** **Desbordamiento de búfer** (cómo funciona la memoria, la pila y la dirección de retorno), cracking e ingeniería inversa.
  - **6:12** Código abierto frente a cerrado.
  - **6:15** Tiendas de apps y "jardines vallados", **firma de código**, y qué pasa si una app de confianza se vuelve maliciosa.
  - **6:24** Bases de datos de vulnerabilidades: **CVE, CVSS, EPSS**.

## 6:26:14 – final · Proteger la privacidad
- **6:27** Historial del navegador y **registros del servidor**: borrar tu historial no borra lo que sabe el servidor.
- **6:33** La cabecera **Referer** (le dice a la web de dónde vienes) y cómo limitarla.
- **6:45** User-Agent y **huella digital del navegador** (*fingerprinting*). Una VPN **no** evita el fingerprinting.
- **6:51** Almacenamiento local (localStorage) y llamadas con el número falseado (spoofing).
- **6:54** **Cookies de sesión** frente a **cookies de rastreo**.
- **7:00** **Parámetros de rastreo** en las URL (click IDs).
- **7:06** **Cookies de terceros**: el ejemplo de una imagen de anuncio que cargan a la vez Harvard, Yale y Stanford, y así el tercero ve todo tu recorrido.
- **7:15** Una clasificación de navegadores según privacidad (Firefox sale bien parado) y el **modo incógnito**.
- **7:18** **Supercookies** que inyectan las operadoras.
- **7:24** **DNS** sin cifrar (puerto 53), que revela qué webs visitas. **DNS over HTTPS / TLS**.
- **7:33** **VPN** otra vez: qué resuelve y qué no.
- **7:36** **Tor** (enrutamiento cebolla) y sus límites.
- **7:42** **Ubicación**: apps con acceso "siempre". Termina con más ejemplos de los datos que vamos soltando.
