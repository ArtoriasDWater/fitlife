import 'package:flutter/material.dart';
import '../utils/validators.dart'; // Importamos tu clase validadora
import '../screens/info_screen.dart';

class RegisterFormScreen extends StatefulWidget {
  const RegisterFormScreen({super.key});

  @override
  State<RegisterFormScreen> createState() => _RegisterFormScreenState();
}

class _RegisterFormScreenState extends State<RegisterFormScreen> {
  // Clave global para identificar el formulario y validarlo
  final _formKey = GlobalKey<FormState>();

  // Variable para controlar la visibilidad de la contraseña
  bool _isObscure = true;

  // Controladores (opcional, por si quieres enviar los datos a una API luego)
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _passwordConfirmationController =
      TextEditingController();
  final TextEditingController _ageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Fondo suave
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // --- LOGO O TITULO ---
              const Icon(
                Icons.lock_person_rounded,
                size: 80,
                color: Colors.red,
              ),
              const SizedBox(height: 20),
              const Text(
                'Bienvenido a Fit Life',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
              const Text(
                'Registrate para poder acceder',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 40),

              // --- FORMULARIO ---
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey, // Asignamos la llave
                  child: Column(
                    children: [
                      // Campo Email
                      TextFormField(
                        controller: _nameController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: 'Nombre',
                          prefixIcon: const Icon(Icons.person),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        // AQUÍ USAMOS TU CLASE VALIDATORS
                        validator: Validator.validateName,
                      ),

                      const SizedBox(height: 20),

                      TextFormField(
                        controller: _ageController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: 'Edad',
                          prefixIcon: const Icon(Icons.wc),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        // AQUÍ USAMOS TU CLASE VALIDATORS
                        validator: Validator.validateAge,
                      ),

                      const SizedBox(height: 20),

                      // Campo Password
                      TextFormField(
                        controller: _passwordController,
                        obscureText: _isObscure, // Ocultar texto
                        decoration: InputDecoration(
                          errorMaxLines: 2,
                          labelText: 'Contraseña',
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _isObscure
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () {
                              setState(() {
                                _isObscure = !_isObscure;
                              });
                            },
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        // AQUÍ USAMOS TU CLASE VALIDATORS
                        validator: Validator.validatePassword,
                      ),

                      const SizedBox(height: 20),

                      TextFormField(
                        controller: _passwordConfirmationController,
                        obscureText: _isObscure, // Ocultar texto
                        decoration: InputDecoration(
                          errorMaxLines: 2,
                          labelText: 'Confirmar contraseña',
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _isObscure
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () {
                              setState(() {
                                _isObscure = !_isObscure;
                              });
                            },
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        // AQUÍ USAMOS TU CLASE VALIDATORS
                        validator: Validator.validateConfirmPassword,
                      ),

                      SizedBox(height: 20),

                      // Botón de Login
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.indigo,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            // Acción de validación
                            if (_formKey.currentState!.validate()) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => InfoScreen(
                                    name: _nameController.text,
                                    age: _ageController.text,
                                  ),
                                ),
                              );
                              // Si retorna true, todo está correcto
                              // ScaffoldMessenger.of(context).showSnackBar(
                              //   const SnackBar(
                              //     content: Text(
                              //       'Formulario válido. Procesando...',
                              //     ),
                              //     backgroundColor: Colors.green,
                              //   ),
                              // );
                              // Aquí llamarías a tu servicio de autenticación
                            }
                          },
                          child: const Text(
                            'INGRESAR',
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
