# Introducción a la IA generativa y los agentes (Microsoft Learn)

> 🇬🇧 [English version](en/README.md)

Apuntes del módulo **"Introduction to generative AI and agents"** de Microsoft Learn (Fundamentos de IA generativa).

- **Curso:** [Fundamentals of generative AI](https://learn.microsoft.com/en-us/training/modules/fundamentals-generative-ai/)
- **Entidad:** Microsoft Learn
- **Idioma del curso:** inglés (estos apuntes están traducidos y resumidos al español)
- **Duración:** unos 37 minutos, en 7 unidades
- **Formato:** vídeo o texto con imágenes (el texto es más detallado que los vídeos)
- **Cuándo lo hice:** diciembre de 2026
- **Estado:** ✅ Completado: evaluación del módulo superada (6/6) y logro obtenido el 14 de diciembre de 2026

## 🏆 Logro

<img src="img/logro.png" width="500" alt="Logro: Introducción a la inteligencia artificial y los agentes generativos">

Logro de Microsoft Learn **"Introducción a la inteligencia artificial y los agentes generativos"**, con la etiqueta *Evaluación del módulo superada*. Está guardado en el perfil de Microsoft Learn, en la sección **Logros**.

🔗 **Verificar logro:** <https://learn.microsoft.com/api/achievements/share/es-es/NievesNez-5711/FP75YBCX?sharingId=A45009EBB7C60B27>

## Índice

| # | Unidad | Duración |
|---|--------|----------|
| 1 | Introducción | 1 min |
| 2 | Modelos de lenguaje grandes (LLM) | 5 min |
| 3 | Prompts | 5 min |
| 4 | Agentes de IA | 5 min |
| 5 | Ejercicio: explorar la IA generativa | 15 min |
| 6 | Evaluación del módulo | 5 min |
| 7 | Resumen | 1 min |

---

## 1. Introducción

La IA generativa parece "magia" porque produce contenido original con apariencia humana (texto, poesía, código), pero en realidad se basa en técnicas matemáticas de estadística, ciencia de datos y aprendizaje automático refinadas durante años. El módulo explica los conceptos clave detrás de esa "magia" y cómo la IA generativa impulsa una nueva generación de **agentes de IA**.

---

## 2. Modelos de lenguaje grandes (LLM)

Los **LLM** (y sus versiones más compactas, los **SLM** o modelos de lenguaje pequeños) capturan las relaciones lingüísticas y semánticas entre palabras y frases. Con ellas razonan sobre lenguaje natural y generan respuestas relevantes.

En esencia, un LLM genera **completions** (continuaciones) a partir de un **prompt**: es como el texto predictivo del móvil, pero mucho más potente. El modelo identifica qué palabras previas influyen más en la siguiente y predice la continuación más probable.

> Ejemplo: ante "Oí a un perro…", las palabras *oí* y *perro* son las pistas más útiles para predecir *ladrar*.

### Tokenización

- Los LLM no trabajan con palabras sino con **tokens**: palabras, subpalabras (p. ej. "un" en *unbelievable*), signos de puntuación y secuencias frecuentes de caracteres.
- El primer paso del entrenamiento es dividir el texto en tokens y asignar a cada uno un **ID entero único**.
- Los modelos actuales tienen vocabularios de **cientos de miles de tokens**.

### Transformers

A cada token se le asigna un **vector** (lista de valores numéricos). Estos vectores se transforman en **embeddings**: vectores que codifican el significado del token según los contextos en que aparece.

Un **transformer** tiene dos bloques:

- **Encoder:** crea los embeddings mediante **atención** (evalúa cómo influyen en cada token los tokens que lo rodean). La **atención multi-cabeza** procesa varios elementos en paralelo y el resultado pasa por una red neuronal totalmente conectada.
- **Decoder:** usa los embeddings para predecir el siguiente token más probable de una secuencia iniciada por un prompt (también con atención y una red feed-forward).

### Vectores iniciales y codificación posicional

- Los valores iniciales de los vectores se asignan **aleatoriamente**.
- Se añade una **codificación posicional** que indica dónde aparece cada token en la secuencia, porque el orden importa.
- En el ejemplo se usan vectores de 3 dimensiones; en la realidad tienen **miles**.

### Atención y embeddings

- La capa de atención pondera los tokens vecinos según su influencia. En "oí a un perro ladrar", *oí* y *perro* pesan más que *a* o *un* para el token *ladrar*.
- Con grandes volúmenes de texto, el modelo aprende qué tokens suelen aparecer juntos.
- Los embeddings pueden verse como **vectores en un espacio multidimensional**: tokens usados en contextos parecidos apuntan en direcciones similares (*perro* ≈ *cachorro* ≈ *gato*, pero lejos de *coche* o *monopatín*).
- La cercanía semántica se mide con la **similitud coseno**.

### Predicción de completions

- El decoder predice token a token; en cada paso solo considera los tokens **anteriores**.
- En el entrenamiento se usa **atención enmascarada** (se ignoran los tokens posteriores) y se compara la predicción con el token real para ajustar los pesos.
- En inferencia, el token predicho se añade a la secuencia y el proceso se repite hasta que el modelo predice el final.

> Ejemplo: ante "Cuando mi perro era un…", el modelo predice *cachorro* antes que *gato* o *monopatín*.

---

## 3. Prompts

Un **prompt** es la entrada que se le da a un LLM (pregunta, orden o comentario); el modelo responde con una **completion**.

### Tipos de prompt

| Tipo | Función | Quién lo define |
|------|---------|-----------------|
| **System prompt** | Fija comportamiento, tono y restricciones del modelo | Normalmente la aplicación |
| **User prompt** | Pide una respuesta concreta a una pregunta o instrucción | El usuario (o la app en su nombre) |

El modelo responde al prompt del usuario respetando las pautas del system prompt.

### Historial de conversación

Las apps suelen guardar el historial y enviar versiones resumidas en los prompts siguientes. Así una pregunta de seguimiento se entiende en el contexto de lo hablado antes.

### RAG (Retrieval Augmented Generation)

Técnica que **recupera información** (documentos, correos…) y la añade al prompt para que la respuesta esté **fundamentada** en esos datos.

> Ejemplo: un asistente de gastos busca primero en la política de gastos de la empresa las secciones sobre viajes y las incluye en el prompt, de modo que el modelo da una respuesta concreta en lugar de una genérica.

### Consejos para mejores prompts

- **Sé claro y específico:** instrucciones explícitas funcionan mejor que el lenguaje vago.
- **Añade contexto:** tema, público o formato deseado.
- **Usa ejemplos** del estilo que buscas.
- **Pide estructura:** viñetas, tablas, listas numeradas.

---

## 4. Agentes de IA

Los **agentes** son aplicaciones basadas en IA generativa que razonan y generan lenguaje natural, **automatizan tareas usando herramientas** y actúan según el contexto.

### Componentes

1. **Modelo de lenguaje (LLM):** el "cerebro" para comprender y razonar.
2. **Instrucciones:** un system prompt que define su rol y comportamiento (su "descripción del puesto").
3. **Herramientas:**
   - **De conocimiento:** acceso a información (buscadores, bases de datos).
   - **De acción:** realizar tareas (enviar correos, actualizar calendarios, controlar dispositivos).

### Sistemas multiagente

Varios agentes especializados colaboran (uno recopila datos, otro los analiza, otro actúa), como un equipo humano. Se comunican entre sí mediante prompts, y la IA generativa decide qué tareas hacen falta y qué agente se encarga de cada una.

---

## 5. Ejercicio práctico: explorar la IA generativa y los agentes

Laboratorio de ~15 minutos en el navegador. Se usa un modelo de IA generativa para un caso de ejemplo: un agente de **historia de la informática** que busca información sobre personajes, hechos y tecnologías.

- **Instrucciones del lab:** <https://microsoftlearning.github.io/mslearn-ai-concepts/Instructions/exercises/02-generative-ai.html>
- **Apps usadas:** [Chat Playground](https://aka.ms/chat-playground) y [Model Coder](https://aka.ms/model-coder)

### Requisitos

- CPU de 64 bits con 8 núcleos; GPU recomendada
- 8 GB de RAM como mínimo (16 GB recomendados)
- Unos 300–800 MB libres para guardar el modelo en caché
- Chrome, Edge o Firefox actualizado, con WASM SIMD (WebGPU recomendado)
- Micrófono y altavoces, solo para las funciones de voz

> El Chat Playground usa **Microsoft Phi 4 Mini** en la GPU si el navegador admite WebGPU; si no, lo ejecuta en la CPU, con respuestas de menor calidad. Si eso también falla, entra en **modo básico**: sin modelo, con respuestas sacadas de Wikipedia.

### Paso 1: chatear con un modelo

1. Abre el Chat Playground y espera a que el modelo se descargue (la primera vez puede tardar varios minutos; después queda en caché).
2. Escribe `Who was Ada Lovelace?` y revisa la respuesta.
3. Pregunta a continuación `Tell me more about her work with Charles Babbage.` El modelo entiende que *her* es Ada Lovelace porque **el historial de la conversación se incluye en el prompt**. En modo básico no hay historial.
4. Pulsa **New chat (💬)** para borrar el historial.
5. Escribe `List three facts about Ada Lovelace.` Con el modelo Phi, el prompt cambia el estilo de la respuesta; en modo básico solo se buscan palabras clave en Wikipedia.

> **Idea clave:** un LLM genera la respuesta en el momento, así que el prompt influye mucho en el resultado. Eso lo hace más flexible que un buscador tradicional, pero también significa que la respuesta puede no estar basada en fuentes fiables.

### Paso 2: dar instrucciones (system prompt)

1. Pulsa **New chat** para empezar de nuevo.
2. En el panel izquierdo, en **Instructions**, pon:
   ```text
   You are an expert in the history of computing and AI. You provide succinct and concise responses.
   ```
3. Pregunta `What can you tell me about ELIZA?` y después `How did it compare to modern LLMs?`

### Paso 3: añadir una herramienta de búsqueda web

1. En el panel izquierdo, despliega **Tools**.
2. En la lista **Add**, elige **Web search** (no *File_search*).
3. Pregunta `Find a vintage computer store near Seattle` (o tu ciudad). El modelo busca en la web información actual.

### Paso 4: ver el uso de tokens

1. Pulsa el botón **Monitor** (icono de gráfico de barras), arriba a la derecha del chat, para ver los tokens de entrada y de salida de la sesión.
2. Cierra el cuadro de diálogo.

> Con un modelo local no hay coste. Con un modelo alojado (por ejemplo, en **Microsoft Foundry**) se cobra según los tokens, así que vigilar el uso es clave para controlar costes.

### Paso 5: explorar el código cliente (OpenAI SDK en Python)

1. Abre **Model Coder**: un entorno de Python en el navegador con una librería que imita las clases principales del SDK de OpenAI.
2. Elige la plantilla **Simple chat (Responses API)**.
3. Cambia las instrucciones del modelo por las del paso 2:

```python
# import namespace
from openai import OpenAI

def main():
    try:
        # Configuration settings
        endpoint = "https://local/openai"
        key = "key123"
        model_name = "phi"

        # Initialize the OpenAI client
        openai_client = OpenAI(
            base_url=endpoint,
            api_key=key
        )

        # Loop until the user wants to quit
        while True:
            input_text = input('\nEnter a prompt (or type "quit" to exit): ')
            if input_text.lower() == "quit":
                print("Goodbye!")
                break
            if len(input_text) == 0:
                print("Please enter a prompt.")
                continue

            # Get a response
            response = openai_client.responses.create(
                model=model_name,
                instructions="You are an expert in the history of computing and AI. You provide succinct and concise responses.",
                input=input_text
            )
            print(response.output_text)

    except Exception as ex:
        print(ex)

if __name__ == '__main__':
    main()
```

4. Ejecuta el código con **▶ (Run code)**; la salida aparece en el panel **Terminal**.
5. Prueba preguntas como:
   - `Tell me about the Commodore 64`
   - `What can you tell me about the ZX Spectrum?`
   - `Who was Grace Hopper?`
   - `What was Alan Turing's contribution to AI?`
6. Escribe `quit` para terminar.

> **Extra:** Model Coder trae más ejemplos: la API **ChatCompletions** (más antigua, pero todavía muy usada) y ejemplos de la Responses API con historial de conversación, *streaming* y procesamiento asíncrono.

### Conclusión del ejercicio

Las respuestas de un modelo cambian según las **instrucciones**, las **herramientas** y el **conocimiento** que se le den. Los desarrolladores crean apps y agentes con APIs compatibles con OpenAI en Python. Microsoft Foundry, en Azure, ofrece una interfaz parecida y también se puede usar con el SDK de OpenAI.

---

## 6. Evaluación del módulo

6 preguntas tipo test (~5 min, 200 XP). La respuesta correcta está marcada con ✅ (verificadas con la corrección oficial de Microsoft Learn).

**1. ¿Qué es un modelo de lenguaje grande (LLM)?**
- ✅ Un tipo de modelo de IA diseñado para generar texto parecido al humano.
- Un modelo que solo procesa imágenes, no texto.
- Un modelo pequeño y eficiente para dispositivos móviles.

**2. ¿Para qué sirve la tokenización?**
- Para ordenar alfabéticamente las palabras de una frase.
- ✅ Para dividir el texto en unidades más pequeñas.
- Para convertir el texto en código binario que procese el ordenador.

**3. ¿Qué son los embeddings?**
- Palabras extra que añade un transformer para mejorar la generación de texto.
- Modelos de lenguaje pequeños para tareas concretas.
- ✅ Representaciones vectoriales de los tokens que capturan su significado semántico.

**4. ¿Qué hace una capa de atención en un transformer?**
- Elimina las palabras irrelevantes del texto de entrada.
- ✅ Examina las relaciones entre cada token y los tokens que lo rodean.
- Marca el contenido inapropiado del texto generado.

**5. ¿Para qué sirve un system prompt?**
- ✅ Para dar contexto e instrucciones al modelo de IA.
- Para configurar un modelo de IA generativa para un sistema operativo concreto.
- Para guardar las preferencias del usuario para futuras interacciones.

**6. ¿Qué es un agente en el contexto de la IA?**
- ✅ Un sistema de IA que puede realizar tareas en nombre de un usuario.
- Un modelo de IA generativa que funciona en secreto.
- Un operador humano al que los modelos derivan las peticiones que no pueden resolver.

---

## 7. Resumen

- La IA generativa es un campo en rápida evolución que permite generar lenguaje, código, imágenes y más.
- Los **LLM** interpretan el lenguaje mediante tokens, embeddings y transformers.
- Se interactúa con ellos mediante **prompts** (system y user), enriquecidos con historial y **RAG**.
- Los **agentes de IA** combinan LLM + instrucciones + herramientas para actuar como asistentes digitales.

## Glosario rápido

| Término | Definición |
|---------|------------|
| **Token** | Unidad mínima de texto que procesa el modelo (palabra, subpalabra, signo…) |
| **Embedding** | Vector que representa el significado de un token según su contexto |
| **Transformer** | Arquitectura con bloques encoder y decoder basada en atención |
| **Atención** | Mecanismo que pondera la influencia de unos tokens sobre otros |
| **Similitud coseno** | Medida de cercanía semántica entre dos vectores |
| **Prompt / Completion** | Entrada al modelo / respuesta generada |
| **RAG** | Recuperar datos relevantes y añadirlos al prompt |
| **Agente** | App que usa un LLM, instrucciones y herramientas para ejecutar tareas |

## Recursos adicionales

- [Curso en Microsoft Learn](https://learn.microsoft.com/en-us/training/modules/fundamentals-generative-ai/)
- *Attention Is All You Need* (artículo original sobre la arquitectura transformer)
- What are large language models (LLMs)? — Microsoft
- What is retrieval-augmented generation (RAG)? — Microsoft
- Agent Factory: The new era of agentic AI — Microsoft
