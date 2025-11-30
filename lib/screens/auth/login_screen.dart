import 'package:customers_order_app/screens/auth/register_screen.dart';
import 'package:customers_order_app/screens/pages/profile_page.dart';
import 'package:customers_order_app/services/auth_services.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final authService = AuthServices();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void login() async {
    FocusScope.of(context).unfocus();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Email & password are required")),
      );
      return;
    }

    try {
      await authService.signInWithEmailPassword(email, password);
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ProfileScreen()),
        );
      }
    } on AuthException catch (e) {
      if (e.message.contains("Email not confirmed")) {
        await Supabase.instance.client.auth.resend(
          type: OtpType.signup,
          email: email,
        );

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "Please confirm your email. Verification sent again.",
            ),
          ),
        );
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Auth error: ${e.message}")),
    );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Unexpected error: $e")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: ListView(
          children: [
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: "Your Email"),
            ),
            SizedBox(height: 10),
            TextField(
              decoration: const InputDecoration(labelText: "Password"),
              controller: _passwordController,
            ),
            SizedBox(height: 30),
            ElevatedButton(onPressed: login, child: const Text("Login")),
            SizedBox(height: 10),

            GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const RegisterScreen()),
              ),
              child: Center(child: Text("Don't have an account? Sign Up")),
            ),
          ],
        ),
      ),
    );
  }
}
