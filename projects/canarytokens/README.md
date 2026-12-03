# Trampas digitales con Canarytokens

Detectar a un intruso con archivos, enlaces y credenciales trampa que avisan en cuanto alguien los toca.

> **Estado:** en curso. Los resultados y capturas marcados como _pendiente_ se completan tras las pruebas.

## Qué es un canarytoken

Un canarytoken (o *honeytoken*) es un recurso falso que no tiene ningún uso legítimo: un documento, una URL o unas credenciales. Como nadie debería tocarlo, **cualquier acceso es sospechoso por definición**. Cuando alguien lo abre o lo usa, el token "llama a casa" y recibo una alerta con datos del acceso.

Uso [canarytokens.org](https://canarytokens.org/generate), el servicio gratuito de Thinkst: no requiere cuenta ni instalar nada. También se puede autoalojar ([repositorio](https://github.com/thinkst/canarytokens)).

### Por qué es útil

- **Casi sin falsos positivos:** a diferencia de un antivirus o un IDS, no hay que interpretar comportamientos. Si salta, alguien ha tocado algo que no debía.
- **Detecta lo que otras defensas no ven:** un intruso que ya ha entrado con credenciales válidas, o un empleado curioseando donde no debe.
- **Coste cero** y minutos de configuración.

## Cómo funciona

```
Intruso abre el documento / visita la URL / usa la clave
        ↓
El token hace una petición (HTTP o DNS) a canarytokens.org
        ↓
canarytokens.org registra: token, fecha y hora, IP de origen, user-agent, geolocalización
        ↓
Me llega una alerta por email con la nota que identifica la trampa
```

## Laboratorio

- **Entorno:** _pendiente_ (p. ej. VM Windows 10 en VirtualBox y mi equipo personal)
- **Alertas:** email
- Todas las trampas están en **equipos propios**.

## Trampa 1: documento Word

**Tipo:** MS Word Document

**Cómo funciona:** el .docx lleva incrustado un recurso remoto. Al abrirlo, Word intenta cargarlo y eso dispara la alerta.

**Despliegue:** _pendiente_ (nombre del archivo y ubicación, p. ej. `Nominas_2026.docx` en una carpeta "RRHH")

> 📸 Captura: creación del token

> 📸 Captura: documento colocado en la carpeta

> 📸 Captura: alerta recibida

**Resultado:** _pendiente_

**Lo que aprendí:** _pendiente_. Punto a comprobar: Word abre los archivos descargados en **Vista protegida**, que bloquea el contenido remoto. La alerta solo salta al pulsar "Habilitar edición". Tampoco salta si se abre en Google Drive, en un visor del móvil o convertido a PDF.

## Trampa 2: URL (Web bug)

**Tipo:** Web bug

**Cómo funciona:** es una URL única. Cualquier visita genera una alerta.

**Despliegue:** _pendiente_ (p. ej. en `acceso_panel_admin.txt` o como marcador del navegador)

> 📸 Captura: creación del token

> 📸 Captura: archivo con la URL

> 📸 Captura: alerta recibida

**Resultado:** _pendiente_

## Trampa 3: credenciales falsas (AWS API keys)

**Tipo:** AWS API keys

**Cómo funciona:** genera un par de claves de AWS únicas y sin permisos. Si alguien las usa contra la API de AWS, salta la alerta. Es la trampa que más se parece a lo que buscan los atacantes y las herramientas automáticas que rastrean credenciales filtradas.

**Despliegue:** _pendiente_ (p. ej. en `~/.aws/credentials` o un `config.bak`)

**Prueba:**

```bash
aws configure            # introducir las claves falsas
aws sts get-caller-identity
```

El comando falla (las claves no tienen permisos), pero el intento queda registrado.

> 📸 Captura: claves colocadas

> 📸 Captura: alerta recibida

**Resultado:** _pendiente_ (esta alerta suele tardar unos minutos más que las demás)

## Resultados

| Trampa | ¿Saltó? | Tiempo hasta la alerta | Datos recibidos |
|---|---|---|---|
| Documento Word | _pendiente_ | _pendiente_ | _pendiente_ |
| URL | _pendiente_ | _pendiente_ | _pendiente_ |
| Credenciales AWS | _pendiente_ | _pendiente_ | _pendiente_ |

### Cómo leer una alerta

- **Token / memo:** identifica qué trampa ha saltado. Por eso cada trampa lleva una nota que dice dónde está.
- **IP de origen:** desde dónde se accedió. Consultando a quién pertenece (por ejemplo con `whois` o ipinfo.io) se distingue una persona (IP de un operador doméstico o móvil) de un bot o un servicio en la nube.
- **User-agent:** qué programa hizo la petición (navegador, Word, la CLI de AWS, un bot…).

## Uso en una pyme

Ideas de despliegue realista, sin coste y sin mantenimiento:

- **Documento trampa** con nombre atractivo (`Nominas`, `Contraseñas`, `Datos bancarios`) en la carpeta compartida o el NAS: detecta a quien husmea en archivos que no le corresponden o a un atacante que ya está dentro.
- **Credenciales falsas** en el equipo del administrador o en un repositorio de código: detectan robo de credenciales.
- **URL trampa** en un archivo de notas o en la wiki interna como "panel de administración".
- **Alertas** a un email o canal que alguien revise de verdad.

**Qué hacer cuando salta:** identificar la trampa por la nota, comprobar si fue un acceso legítimo (alguien de la empresa), y si no lo fue, tratarlo como incidente: revisar ese equipo, cambiar contraseñas y bloquear la IP si es externa.

**Clave:** lo difícil no es crear las trampas, sino colocarlas donde un intruso las buscaría de verdad.

## Limitaciones

- Dependen de que el intruso las toque: no sustituyen a otras defensas.
- Algunas se pueden evitar (Vista protegida en Word, abrir documentos sin conexión).
- Las vistas previas automáticas de apps de mensajería y los escáneres de correo pueden dispararlas sin que haya una persona detrás.
- La IP registrada puede ser de una VPN, Tor o un proxy.

## Ética

Las trampas solo se despliegan en equipos propios o con permiso explícito. Las IPs y datos de las alertas son datos personales: no se publican, y en las capturas aparecen tapados.

## Recursos

- [canarytokens.org](https://canarytokens.org/generate)
- [Documentación de Canarytokens](https://docs.canarytokens.org/guide/)
- [Repositorio de Thinkst Canarytokens](https://github.com/thinkst/canarytokens)
