import 'package:flutter/material.dart';
import 'package:movie/Library/Provider/auth_provider.dart';
import 'package:movie/Library/Screens/login_screen.dart';
import 'package:movie/Library/Widgets/custom_auth.dart';
import 'package:provider/provider.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController phone = TextEditingController();
  GlobalKey<FormState> ckey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    final sPro = context.watch<AuthProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 46, 91, 113),
        title: Text("Sign Up"),
        centerTitle: true,
      ),
      body: Form(
        key: ckey,
        child: Column(
          children: [
            CustomAuth(
              label: "Name",
              prefixIcon: Icons.person,
              controller: name,
              isPass: false,
            ),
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
                onPressed: sPro.toggle,
                icon: Icon(
                  sPro.isPass ? Icons.visibility_off : Icons.visibility,
                ),
              ),
            ),
            CustomAuth(
              label: "phone",
              prefixIcon: Icons.phone,
              controller: phone,
              isPass: false,
            ),
            ElevatedButton(
              onPressed: () async {
                if (ckey.currentState!.validate()) {
                  final sucses = await sPro.sign(
                    email: email.text,
                    password: password.text,
                    name: name.text,
                    phone: phone.text,
                  );
                  if (!context.mounted) return;
                  if (sucses) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(sPro.auth?.message ?? "")),
                    );
                  }
                }
                if (!context.mounted) return;
              },
              child: Text("Sign Up"),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              },
              child: Text("i have account"),
            ),
          ],
        ),
      ),
    );
  }
}
