-- Tabla para el Proyecto B: Historial del Chatbot
CREATE TABLE historial_chatbot (
    id SERIAL PRIMARY KEY,
    mensaje_usuario TEXT NOT NULL,
    intencion_detectada VARCHAR(50), -- Ej: 'clima', 'pais', 'wiki', 'chiste'
    respuesta_bot TEXT NOT NULL,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Creamos un índice para acelerar las búsquedas por fecha si el bot crece
CREATE INDEX idx_historial_fecha ON historial_chatbot(fecha DESC);