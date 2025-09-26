import 'package:flutter/material.dart'; // Biblioteca para construir interfaces gráficas en Flutter
import 'package:shared_preferences/shared_preferences.dart'; // Acceso al almacenamiento local del dispositivo

// Pantalla que se muestra después del inicio de sesión exitoso
class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  // Recupera el correo electrónico almacenado en SharedPreferences
  Future<String?> obtenerCorreo() async {
    final prefs = await SharedPreferences.getInstance(); // Obtiene instancia de preferencias compartidas
    return prefs.getString('correo_usuario'); // Retorna el valor asociado a la clave 'correo_usuario'
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: obtenerCorreo(), // Ejecuta la función para obtener el correo
      builder: (context, snapshot) {
        final correo = snapshot.data ?? 'Usuario'; // Si no hay correo, se usa un valor por defecto

        return Scaffold(
          appBar: AppBar(
            centerTitle: true, // Centra el título en la barra superior
            title: const Text("PUFFY AMIGURUMIS"), // Título de la pantalla
            backgroundColor: const Color.fromARGB(255, 138, 210, 243), // color para fondo de la AppBar
          ),
          body: Container(
            color: const Color.fromARGB(255, 174, 228, 253), // color para fondo del cuerpo
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center, // Centra los elementos verticalmente
                children: [
                  const Text(
                    "Bienvenido",
                    style: TextStyle(
                      fontSize: 30, // Tamaño grande para destacar el saludo
                      fontWeight: FontWeight.bold, // Negrita para énfasis
                      color: Color.fromARGB(255, 51, 138, 165), // color para texto de bienvenida
                    ),
                    textAlign: TextAlign.center, // Centra el texto horizontalmente
                  ),
                  Text(
                    correo, // Muestra el correo recuperado
                    style: const TextStyle(
                      fontSize: 30, // Tamaño similar al saludo
                      fontWeight: FontWeight.w500, // Seminegrita para diferenciar del título
                      color: Color.fromARGB(255, 51, 138, 165), // color para texto del correo
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12), // Espacio vertical entre elementos
                  const Text(
                    " Hemos validado tu identidad correctamente",
                    style: TextStyle(
                      fontSize: 18, // Tamaño más pequeño para texto secundario
                      color: Color.fromARGB(255, 51, 138, 165), // color para texto de confirmación
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}