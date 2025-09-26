import 'package:eva01/task_memory.dart'; // Importa la pantalla de recuperación de contraseña
import 'package:eva01/task_screen.dart'; // Importa la pantalla principal tras login exitoso
import 'package:flutter/material.dart'; // Framework para construir interfaces gráficas
import 'package:shared_preferences/shared_preferences.dart'; // Manejo de almacenamiento local

class LoginFields extends StatefulWidget {
  const LoginFields({super.key});

  @override
  State<LoginFields> createState() => _LoginFieldsState(); // Crea el estado asociado al widget LoginFields
}

class _LoginFieldsState extends State<LoginFields> {
  final _formKey = GlobalKey<FormState>(); // Clave para validar el formulario
  final _emailCtrl = TextEditingController(); // Controlador para el campo de email
  final _passCtrl = TextEditingController(); // Controlador para el campo de contraseña
  bool _obscure = true; // Controla si la contraseña se muestra u oculta
  bool _loading = false; // Indica si el formulario está en estado de carga
  String? _error; // Variable para almacenar mensajes de error

  @override
  void dispose() {
    _emailCtrl.dispose(); // Libera recursos del controlador de email
    _passCtrl.dispose(); // Libera recursos del controlador de contraseña
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus(); // Cierra el teclado si está abierto
    final ok = _formKey.currentState?.validate() ?? false; // Valida el formulario
    if (!ok) return;

    setState(() {
      _loading = true; // Activa el estado de carga
      _error = null; // Limpia errores anteriores
    });

    final prefs = await SharedPreferences.getInstance(); // Obtiene instancia de almacenamiento local
    await prefs.setString('correo_usuario', _emailCtrl.text.trim()); // Guarda el correo ingresado

    try {
      await Future.delayed(const Duration(milliseconds: 3000)); // Simula espera de procesamiento
      if (!mounted) return;

      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const TaskScreen())); // Navega a la pantalla principal
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = "Credenciales inválidas o error de red"); // Muestra mensaje de error
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("No pudimos iniar sesión, intenta nuevamente"), // Muestra notificación inferior
      ));
    } finally {
      if (mounted) setState(() => _loading = false); // Finaliza estado de carga
    }
  }

  @override
  Widget build(BuildContext context) {
    return AutofillGroup(
      child: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: Image.network(
                "https://i.ibb.co/2YLNfxks/puffy-logo-circulo-sin-instagram.png",
                height: 300,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "Bienvenido a Puffy Amigurumis",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: Color.fromARGB(255, 51, 138, 165), // color para texto de bienvenida
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            TextFormField( // Campo de texto para ingresar el correo electrónico
              enabled: !_loading,
              controller: _emailCtrl,
              keyboardType: TextInputType.text,
              autocorrect: false, //Desactiva el autocorrector
              enableSuggestions: false, //Desactiva el teclado predictivo
              autofillHints: const [AutofillHints.email],
              decoration: InputDecoration(
                labelText: "Email",
                hintText: "Ej: puffy@amigurumis.cl",
                prefixIcon: const Icon(
                  Icons.email_rounded,
                  color: Color.fromARGB(255, 137, 222, 243), // color para ícono del campo email
                ),
                border: const OutlineInputBorder(),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 51, 138, 165), // color para borde activo del campo email
                    width: 2,
                  ),
                ),
                enabledBorder: const OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 137, 222, 243), // color para borde inactivo del campo email
                    width: 1.5,
                  ),
                ),
              ),
              validator: (v) {
                final value = v?.trim() ?? '';
                if (value.isEmpty) return "Ingrese su Email";
                final emailOk = RegExp(r'^\S+@\S+\.\S+$').hasMatch(value);
                return emailOk ? null : "Email No Válido";
              },
              textInputAction: TextInputAction.next,
              onFieldSubmitted: (_) => FocusScope.of(context).nextFocus(),
            ),
            const SizedBox(height: 16),
            TextFormField( // Campo de texto para ingresar la contraseña
              enabled: !_loading,
              controller: _passCtrl,
              obscureText: _obscure,
              autocorrect: false, //Desactiva el autocorrector
              enableSuggestions: false, //Desactiva el teclado predictivo
              autofillHints: const [AutofillHints.password],
              decoration: InputDecoration(
                labelText: "Contraseña",
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(
                  Icons.lock_outlined,
                  color: Color.fromARGB(255, 137, 222, 243), // color para ícono del campo contraseña
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 51, 138, 165), // color para borde activo del campo contraseña
                    width: 2,
                  ),
                ),
                enabledBorder: const OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 137, 222, 243), // color para borde inactivo del campo contraseña
                    width: 1.5,
                  ),
                ),
                suffixIcon: IconButton(
                  onPressed: () => setState(() => _obscure = !_obscure),
                  icon: Icon(
                    _obscure ? Icons.visibility : Icons.visibility_off,
                    color: const Color.fromARGB(255, 137, 222, 243), // color para ícono de visibilidad
                  ),
                  tooltip: _obscure ? "Mostrar" : "Ocultar",
                ),
              ),
              validator: (validadorContrasena) {
                if (validadorContrasena == null ||
                    validadorContrasena.isEmpty) {
                  return "Ingrese su contraseña";
                }
                if (validadorContrasena.length < 6) {
                  return "La contraseña debe contener mínimo 6 caracteres";
                }
                return null;
              },
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 16),
            if (_error != null)
              Text(
                _error!,
                style: const TextStyle(
                  color: Color.fromARGB(255, 51, 138, 165), // color para texto de error
                ),
                textAlign: TextAlign.center,
              ),
            const SizedBox(height: 16),
            SizedBox(
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 51, 138, 165), // color para fondo del botón
                  foregroundColor: Colors.white, // color para texto del botón
                ),
                onPressed: _loading ? null : _submit,
                child: _loading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Color.fromARGB(255, 13, 100, 182), // color para imagen de cargando
                          ),
                        ),
                      )
                    : const Text("INGRESAR"),
              ),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: _loading
                  ? null
                  : () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const TaskMemory()),
                      );
                    },
              child: const Text(
                "¿Olvidaste tu contraseña?",
                style: TextStyle(
                  color: Color.fromARGB(255, 48, 113, 167), // color para texto del botón de recuperación
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}