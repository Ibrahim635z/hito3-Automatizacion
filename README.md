# 🤖 Chatbot Multiherramienta - Hito 3



**Autor:** **Ibrahim Mohamed Ahmed** 
**Asignatura:** Desarrollo de Agentes IA - 2º DAW  
**Profesora:** Ana María Fuentes Conde

---

## 📋 Descripción del Proyecto
Este proyecto implementa un asistente conversacional inteligente (Proyecto B) orquestado con **n8n**. El chatbot es capaz de analizar la intención del usuario mediante un modelo LLM local (**Ollama - Mistral**), decidir qué herramienta externa consultar y generar una respuesta natural basándose en los datos obtenidos.

Todas las interacciones, intenciones detectadas y respuestas del bot se almacenan persistentemente en una base de datos **PostgreSQL**.

### 🎥 Vídeo Demostración
[👉 Enlace al vídeo demostrativo en YouTube](https://www.youtube.com/watch?v=FXhvI-DG8ck)

---

## 🏗️ Arquitectura y Flujo de Trabajo

El sistema está completamente containerizado con Docker Compose y se compone de:
1. **n8n:** Orquestador visual del flujo.
2. **Ollama (Mistral):** Actúa doblemente como clasificador de intenciones (router) y redactor final.
3. **PostgreSQL:** Persistencia del historial conversacional.
4. **APIs Externas:** OpenMeteo (Clima), REST Countries (Países), Wikipedia (Conocimiento), JokeAPI (Chistes).

### Flujo visual en n8n
![Workflow Completo](docs/capturas/workflow_completo.png)

### Enrutamiento Semántico (Switch)
El nodo Switch dirige el tráfico dependiendo del análisis previo de la IA:
![Nodo Switch](docs/capturas/nodo_switch.png)

### Base de datos (Postgres)
El nodo Postgres guarda en la base de datos el resultado.
![Nodo Switch](docs/capturas/base_datos.png)


### Respuesta en VSCode 
El resultado con el ultimo nodo se devuelve y podemos verlo desde VSCode
![Nodo Switch](docs/capturas/respuesta.png)

---

## 🚀 Instrucciones de Ejecución

### 1. Requisitos Previos
* Docker y Docker Compose V2 instalados.
* Visual Studio Code con extensión "REST Client".

### 2. Levantar la infraestructura
Clona el repositorio y ejecuta el siguiente comando en la raíz del proyecto para levantar n8n, PostgreSQL y Ollama:
```bash
cd docker
docker compose up -d

```

3. Descarga el modelo Mistral dentro del contenedor de Ollama:
```bash
docker exec -it ollama-chatbot ollama pull mistral

```


4. Accede a n8n en `http://localhost:5678`.
5. Configura las credenciales de PostgreSQL (`postgres`, `admin`, `admin123`) y Ollama (`http://ollama:11434`).
6. Importa el archivo del flujo que se encuentra en `n8n/workflows/chatbot.json`.

---

## 🧪 Pruebas de Funcionamiento

Las pruebas están documentadas y listas para ejecutarse desde el archivo `tests/pruebas.http`.

### 3. Ejecución de prueba desde Visual Studio Code

Al enviar un POST desde VS Code, el sistema procesa la petición y devuelve la respuesta natural redactada por Mistral.

### 4. Persistencia del Historial Conversacional

Cada petición ejecutada con éxito se registra de forma automática en la tabla `historial_chatbot` de PostgreSQL, guardando la pregunta, la intención detectada y la respuesta final.

---

## 💡 Dificultades y Soluciones Implementadas

* **Clasificación estricta de Ollama:** Al principio, el modelo se inventaba intenciones o usaba la ruta "general" para preguntas de conocimiento. Lo solucionamos mejorando el *Prompt Engineering* (Zero-Shot y descripciones restrictivas), prohibiendo usar "general" para datos enciclopédicos.
* **Manejo de errores de APIs Externas:** Implementamos la opción *"Continue On Fail"* en los nodos HTTP Request. Además, añadimos una regla estricta al redactor final de Ollama para que, si recibe un error de la API, pida disculpas amablemente al usuario en lugar de inventarse los datos.
* **Bloqueo por User-Agent:** La API de Wikipedia bloqueaba las peticiones automatizadas lanzando error de conexión. Lo solucionamos inyectando una cabecera HTTP `User-Agent` personalizada en el nodo.
* **IDs duplicados en SQL:** Corregimos un error de inserción (`Key already exists`) eliminando el mapeo manual del ID en n8n para permitir que PostgreSQL gestione el auto-incremento de la clave primaria (`SERIAL`).

