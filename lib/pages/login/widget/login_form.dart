import 'package:aplicacionmovil/pages/datos/users_data.dart';
import 'package:aplicacionmovil/pages/home/mapa_con_rutas_page.dart';
import 'package:aplicacionmovil/pages/home/mapa_page.dart';
import 'package:aplicacionmovil/pages/login/widget/login_desing.dart';
import 'package:flutter/material.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _login() {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Por favor ingresa todos los datos")),
      );
      return;
    }

    final user = UsersData.getUser(email, password);

    if (user != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Bienvenido ${user["email"]}!")));

      if (user["role"] == "admin") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const MapaConRutasPage()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const MapaPage()),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Usuario o contraseña incorrectos ")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return LoginDesign(
      emailController: emailController,
      passwordController: passwordController,
      onLogin: _login,
      onBack: () => Navigator.pop(context),
    );
  }
}
