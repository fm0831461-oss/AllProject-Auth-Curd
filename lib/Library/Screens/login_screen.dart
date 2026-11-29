import 'package:flutter/material.dart';
import 'package:movie/Library/Provider/auth_provider.dart';
import 'package:movie/Library/Screens/home_screen.dart';
import 'package:movie/Library/Screens/sign_up_screen.dart';
import 'package:movie/Library/Widgets/custom_auth.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> ckey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    final lPro = context.watch<AuthProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 46, 91, 113),
        title: Text("Login"),
        centerTitle: true,
      ),
      body: Form(
        key: ckey,
        child: Column(
          children: [
            CustomAuth(
              label: "Email",
              prefixIcon: Icons.email,
              controller: email,
              isPass: false,
            ),
            CustomAuth(
              label: "Password",
              prefixIcon: Icons.lock,
              controller: password,
              isPass: true,
              sufixIcon: IconButton(
                onPressed: lPro.toggle,
                icon: Icon(
                  lPro.isPass ? Icons.visibility_off : Icons.visibility,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                if (ckey.currentState!.validate()) {
                  final sucsses = await lPro.login(
                    email: email.text,
                    password: password.text,
                  );
                  if (!context.mounted) return;
                  if (sucsses) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomeScreen()),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(lPro.auth?.message ?? "")),
                    );
                  }
                }
                if (!context.mounted) return;
              },
              child: Text("login"),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SignUpScreen()),
                );
              },
              child: Text("dont have account"),
            ),
          ],
        ),
      ),
    );
  }
}
