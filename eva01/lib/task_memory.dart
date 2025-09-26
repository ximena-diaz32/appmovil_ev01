import 'package:flutter/material.dart'; // Importa el paquete de componentes visuales

// Widget que representa la pantalla de recuperación de contraseña
class TaskMemory extends StatelessWidget {
  const TaskMemory({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp( // Define la aplicación con estilo Material
      home: Scaffold( // Estructura básica de la pantalla
        backgroundColor: Color.fromARGB(255, 138, 210, 243), // Color de fondo
        body: Center( // Centra el contenido en pantalla
          child: Text('Que Mal...Alguien necesita comer Pasas'), // Mensaje mostrado al usuario
        ),
      ),
    );
  }
}