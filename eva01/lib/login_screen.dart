import 'package:eva01/login_fields.dart'; // Importa el formulario de campos de login
import 'package:flutter/material.dart'; // Importa el framework de interfaz de usuario

// Widget que representa la pantalla principal de inicio de sesión
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold( // Estructura básica de la pantalla
      appBar: AppBar( // Barra superior de la aplicación
        title: const Text("LOGIN"), // Título centrado en la AppBar
        centerTitle: true,
      ),
      body: SafeArea( // Área segura para evitar interferencias con el sistema
        child: Center( 
          child: SingleChildScrollView( // Permite desplazamiento si el contenido excede la pantalla
            padding: const EdgeInsets.all(16), // 
            child: ConstrainedBox( // Limita el ancho máximo del contenido
              constraints: const BoxConstraints(maxWidth: 300),
              child: LoginFields(), // Inserta el formulario de login
            ),
          ),
        ),
      ),
    );
  }
}