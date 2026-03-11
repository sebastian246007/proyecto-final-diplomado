import 'package:diplomado_proyfinal/data/repositories/home_repository.dart';
import 'package:diplomado_proyfinal/data/requests/login_request.dart';
import 'package:diplomado_proyfinal/service/local_notification_service.dart';
import 'package:diplomado_proyfinal/ui/generic/server_error_view.dart';
import 'package:diplomado_proyfinal/ui/home/home_view.dart';
import 'package:diplomado_proyfinal/ui/home/home_viewmodel.dart';
import 'package:diplomado_proyfinal/ui/login/login_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final loginViewModel = context.watch<LoginViewmodel>();
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Hola!",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 5),

              const Text(
                "Te damos la bienvenida",
                style: TextStyle(fontSize: 18, color: Colors.black87),
              ),

              const SizedBox(height: 40),

              _buildTextField(
                controller: _emailController,
                hint: "Correo",
                isPassword: false,
              ),

              const SizedBox(height: 20),

              _buildTextField(
                controller: _passwordController,
                hint: "Contraseña",
                isPassword: true,
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: loginViewModel.isLoading ? null : _login,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE53945),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: loginViewModel.isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          "Ingresar",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required bool isPassword,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFE5E7),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword ? _obscurePassword : false,
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 18,
          ),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                    color: Colors.red,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                )
              : null,
        ),
      ),
    );
  }

  void _login() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Completa todos los campos")),
      );
      return;
    }

    final request = LoginRequest(email: email, contrasenha: password);

    final loginViewModel = context.read<LoginViewmodel>();

    await loginViewModel.requestLogin(request);

    if (loginViewModel.user != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ChangeNotifierProvider(
            create: (_) => HomeViewmodel(HomeRepository()),
            child: const HomeView(),
          ),
        ),
      );
    } else if (loginViewModel.errorMessage!.contains("ClientException:")) {

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ServerErrorView(message: "Error de servidor, intenta de nuevo por favor"),
        ),
      );
    } else {
      final String cleanMessage = loginViewModel.errorMessage!.replaceFirst(
        "Exception: Error de servidor Exception:",
        "Error",
      );

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(cleanMessage)));

     /* LocalNotificationService().showNotification(
        id: 1,
        title: "Error",
        body: cleanMessage,
      );*/
    }

    // else if (!loginViewModel.errorMessage!.isEmpty) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     SnackBar(
    //       content: Text(
    //         cleanMessage,
    //       ),
    //     ),
    //   );
    // }
  }
}
