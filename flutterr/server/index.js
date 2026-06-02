const express = require('express');
const { MongoClient } = require('mongodb');
const cors = require('cors');

const app = express();

// Configuración necesaria para que tu Web App pueda hablar con el servidor
app.use(cors());
app.use(express.json());

// REEMPLAZA "TU_CONTRASEÑA" con tu contraseña real de Atlas
const uri = "mongodb+srv://gael:987654321@suuu.frhplrj.mongodb.net/?appName=suuu";
const client = new MongoClient(uri);

// Función para conectar a la base de datos
async function conectarDB() {
    try {
        await client.connect();
        console.log("------------------------------------------");
        console.log("✅ ¡Conectado exitosamente a MongoDB Atlas!");
        console.log("------------------------------------------");
    } catch (e) {
        console.error("❌ Error de conexión:", e);
    }
}

conectarDB();

// Ruta para recibir los datos desde tu aplicación Flutter Web
app.post('/guardar', async (req, res) => {
    try {
        // Asegúrate de poner el nombre exacto de tu base de datos aquí
        const db = client.db("proyecto_escuela"); 
        const coleccion = db.collection("respuestas");
        
        // Guardamos los datos recibidos (nombre y respuestas)
        const resultado = await coleccion.insertOne(req.body);
        
        console.log("Datos recibidos y guardados con ID:", resultado.insertedId);
        res.status(200).send({ mensaje: '¡Datos guardados correctamente en MongoDB!' });
    } catch (error) {
        console.error("Error al guardar:", error);
        res.status(500).send({ error: 'Error interno del servidor' });
    }
});

// Iniciar el servidor
app.listen(3000, () => {
    console.log('Servidor escuchando en puerto 3000');
});