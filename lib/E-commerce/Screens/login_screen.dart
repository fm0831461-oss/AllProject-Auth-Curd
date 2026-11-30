import 'package:flutter/material.dart';
import 'package:movie/E-commerce/Provider/auth_provider.dart';
import 'package:movie/E-commerce/Screens/home_screen.dart';
import 'package:movie/E-commerce/Widgets/auth_custom.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> ckey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    final logPro = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 65, 83, 92),
        title: Text("Login"),
      ),
      body: Form(
        key: ckey,
        child: Column(
          children: [
            AuthCustom(
              label: "Email",
              controller: email,
              prefixIcon: Icons.email,
            ),
            AuthCustom(
              label: "Pasword",
              controller: password,
              prefixIcon: Icons.lock,
            ),
            ElevatedButton(
              onPressed: () async {
                if (ckey.currentState!.validate()) {
                  final sucsses = await logPro.login(
                    email: email.text,
                    password: password.text,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(logPro.model?.message ?? "")),
                  );
                  if (sucsses) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomeScreen()),
                    );
                  }
                }
              },
              child: Text("Login"),
            ),
          ],
        ),
      ),
    );
  }
}
