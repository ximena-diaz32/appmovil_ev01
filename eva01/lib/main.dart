import 'package:eva01/login_screen.dart'; // Importa la pantalla de inicio de sesión
import 'package:flutter/material.dart'; // Importa el framework de interfaz de usuario

// Función principal que inicia la aplicación
void main() {
  runApp(const MainApp());
}

// Widget raíz de la aplicación
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "LOGIN", // Título de la aplicación
      theme: ThemeData(
        useMaterial3: true, // Activa el diseño Material 3
        colorSchemeSeed: const Color.fromARGB(255, 12, 152, 218) // Color base para el tema
      ),
      home: const LoginScreen(), // Pantalla inicial
    );
  }
}