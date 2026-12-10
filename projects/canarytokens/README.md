# Trampas digitales con Canarytokens

> 🇬🇧 [English version](en/README.md)

Detectar a un intruso con archivos, enlaces y webs trampa que avisan en cuanto alguien los toca.

> **Estado:** completado. Las 3 trampas están creadas y documentadas. Pendiente de hacer saltar la clonación de web de forma orgánica.

## Qué es un canarytoken

Un canarytoken (o *honeytoken*) es un recurso falso que no tiene ningún uso legítimo: un documento, una URL o una web. Como nadie debería tocarlo, **cualquier acceso es sospechoso por definición**. Cuando alguien lo abre o lo usa, el token "llama a casa" y recibo una alerta con datos del acceso.

Uso [canarytokens.org](https://canarytokens.org/generate), el servicio gratuito de Thinkst: no requiere cuenta ni instalar nada. También se puede autoalojar ([repositorio](https://github.com/thinkst/canarytokens)).

### Por qué es útil

- **Casi sin falsos positivos:** si salta, alguien ha tocado algo que no debía.
- **Detecta lo que otras defensas no ven:** un intruso que ya ha entrado con credenciales válidas, o un empleado curioseando donde no debe.
- **Coste cero** y minutos de configuración.

## Cómo funciona

```
Intruso abre el documento / visita la URL / clona la web
        ↓
El token hace una petición (HTTP o DNS) a canarytokens.org
        ↓
canarytokens.org registra: token, fecha y hora, IP de origen, user-agent, geolocalización
        ↓
Me llega una alerta por email con la nota que identifica la trampa
```

## Laboratorio

- **Alertas:** email
- Todas las trampas están en **equipos o dominios propios**.

## Trampa 1: documento Word

**Tipo:** MS Word Document

**Cómo funciona:** el .docx lleva incrustado un recurso remoto. Al abrirlo, Word intenta cargarlo y eso dispara la alerta.

<img src="img/word-token-explicacion.png" width="400" alt="Explicación del token de documento Word">

**Ajustes al crearlo:**

<img src="img/word-token-ajustes.png" width="400" alt="Ajustes del token de documento Word">

> **Nota — AI/Agent Guardrail:** Canarytokens incluye una opción para incrustar en el documento un texto (normalmente en Base64) pensado para **confundir a agentes de IA** que procesen el archivo. El propio panel avisa de que probarlo con tu propia cuenta de IA puede disparar sus salvaguardas y acabar con la cuenta suspendida, así que **no conviene probarlo contra tu propio asistente**. Es una defensa pensada para la época de los agentes automáticos.

> ⚠️ **Aviso:** el documento de ejemplo ([`files/prueba_nivel.docx`](files/prueba_nivel.docx)) es un **canarytoken activo**: si se abre, dispara una alerta. Se publica solo a nivel informativo. Ver el [aviso completo](files/README.md).

**Punto a comprobar:** Word abre los archivos descargados en **Vista protegida**, que bloquea el contenido remoto. La alerta solo salta al pulsar "Habilitar edición". Tampoco salta si se abre en Google Drive, en un visor del móvil o convertido a PDF.

**Resultado:** verificado. La alerta salta al abrir el documento (probado con una prueba propia).

## Trampa 2: URL (Web bug)

**Tipo:** Web bug

**Cómo funciona:** es una URL única. Cualquier visita genera una alerta.

<img src="img/web-bug-activo.png" width="400" alt="Web bug creado y activo">

### Cómo disfrazar el enlace

La URL del token no se puede cambiar, pero sí disfrazar para que no cante:

- **Token "Fast Redirect"** en vez de Web bug: registra el acceso y además redirige a una web real que tú elijas, así quien hace clic no se encuentra una página en blanco y parece un enlace normal.
- **Un acortador** (bit.ly, etc.): oculta la URL del canary de forma natural.
- **Tu propia etiqueta** como texto del enlace ("Documento compartido", "Mira esto") en lugar del nombre de otra empresa.
- **Un QR** que apunte al canary, para la versión "móvil".

> El desajuste entre el texto que se ve y el destino real del enlace es, precisamente, la técnica del phishing. Por eso este ejercicio también enseña a desconfiar de los enlaces y comprobar su destino antes de pulsar.

**Resultado:** verificado. Recibí varios accesos; ver la tabla de resultados.

## Trampa 3: web clonada (Cloned Website)

**Tipo:** Cloned Website (JavaScript) · dominio propio: **hifa.es**

**Cómo funciona:** se añade un pequeño fragmento de JavaScript a las páginas de mi web. Si alguien copia la web y la aloja en otro dominio (lo típico en el phishing, para imitar una web real), el JavaScript detecta que el dominio no es el original y dispara la alerta. Sirve para **detectar clones de tu propia web**.

**Despliegue:** JavaScript insertado en hifa.es (web propia).

**Snippet insertado en hifa.es:**

```javascript
if (window.location.hostname != "hifa.es"
    && !window.location.hostname.endsWith(".hifa.es")) {
  var p = !document.location.protocol.startsWith("http") ? "http:" : document.location.protocol;
  var l = location.href;
  var r = document.referrer;
  var m = new Image();
  m.src = p + "//canarytokens.com/tags/qvb824mbw96dyqye73cwqh30h/post.jsp?l="
          + encodeURI(l) + "&r=" + encodeURI(r);
}
```

El `if` es la clave: el token **solo avisa cuando la página se carga desde un dominio distinto de hifa.es**, es decir, cuando alguien ha clonado la web y la aloja en otro sitio. Los visitantes normales de hifa.es no disparan nada.

> 📸 Captura: alerta al cargar la web clonada desde otro dominio (pendiente, estoy esperando a que alguien la haga saltar)

**Resultado:** _se espera un correo electronico con la ip desde donde se ha lanzado la web clonada_

**Ética:** solo se prueba sobre mi propia web.

## Resultados

| Trampa | ¿Saltó? | Qué lo disparó |
|---|---|---|
| Documento Word | Sí | Mi propia prueba, desde una IP residencial en España |
| URL (Web bug) | Sí, varias veces | Varias IPs residenciales en España (personas) y una IP de Google Cloud (acceso automático, no una persona) |
| Web clonada (hifa.es) | Pendiente | Solo salta si la web se carga desde un dominio distinto de hifa.es |

> **Hallazgo interesante:** el Web bug no solo registró clics de personas (IPs residenciales españolas), sino también un acceso desde una IP de Google Cloud. No era nadie mirando: es una vista previa o un escáner automático (la mensajería y el correo suelen abrir el enlace para comprobarlo antes de mostrarlo). Enseña a no confundir un acceso automático con una persona real.

> **Sobre las IPs:** cada alerta incluye la IP de origen, que es un dato personal. Describo el tipo de IP (residencial / nube) pero no publico las direcciones completas.

### Cómo leer una alerta

- **Token / memo:** identifica qué trampa ha saltado. Por eso cada trampa lleva una nota que dice dónde está.
- **IP de origen:** desde dónde se accedió. Consultándola (por ejemplo con `whois` o ipinfo.io) se distingue una persona (IP de un operador doméstico o móvil) de un bot o un servicio en la nube.
- **User-agent:** qué programa hizo la petición (navegador, Word, un bot…).

> Ojo: las IPs y datos de las alertas son datos personales. No se publican, y en las capturas aparecen tapados.

## Uso en una pyme

- **Documento trampa** con nombre atractivo (`Nominas`, `Contraseñas`) en la carpeta compartida o el NAS: detecta a quien husmea donde no le corresponde.
- **Web clonada:** detecta cuando alguien copia la web de la empresa para montar una campaña de phishing contra sus clientes.
- **URL trampa** en un archivo de notas o en la wiki interna como "panel de administración".
- **Credenciales falsas** (token de AWS API keys) en el equipo del administrador o en un repositorio: detectan robo de credenciales. *Idea para una cuarta trampa más adelante.*

**Qué hacer cuando salta:** identificar la trampa por la nota, comprobar si el acceso fue legítimo y, si no, tratarlo como incidente: revisar el equipo, cambiar contraseñas y bloquear la IP si es externa.

**Clave:** lo difícil no es crear las trampas, sino colocarlas donde un intruso las buscaría de verdad.

## Idea propia: tarjeta de crédito trampa

Un canarytoken de tarjeta de crédito es una tarjeta falsa que avisa cuando alguien intenta cobrarla o usarla. En canarytokens.org no estaba disponible para generarlo, pero me parece una idea muy potente para detectar robos de datos, así que la dejo apuntada como escenario de uso.

**Escenario que he pensado:** colocar una tarjeta falsa dentro de una base de datos, junto a tarjetas reales. Funcionaría como última línea de defensa: si un atacante se salta todas las barreras de seguridad y consigue volcar la base de datos de tarjetas, en cuanto intente usar la tarjeta trampa saltaría la alarma. Así me enteraría del robo de tarjetas aunque todo lo demás hubiera fallado.

## Limitaciones

- Dependen de que el intruso las toque: no sustituyen a otras defensas.
- Algunas se pueden evitar (Vista protegida en Word, abrir documentos sin conexión).
- Las vistas previas de apps de mensajería y los escáneres de correo pueden dispararlas sin que haya una persona detrás.
- La IP registrada puede ser de una VPN, Tor o un proxy.

## Ética

Las trampas solo se despliegan en equipos o dominios propios, o con permiso explícito. Las IPs y datos de las alertas son datos personales: no se publican, y en las capturas aparecen tapados.

## Recursos

- [canarytokens.org](https://canarytokens.org/generate)
- [Documentación de Canarytokens](https://docs.canarytokens.org/guide/)
- [Repositorio de Thinkst Canarytokens](https://github.com/thinkst/canarytokens)
