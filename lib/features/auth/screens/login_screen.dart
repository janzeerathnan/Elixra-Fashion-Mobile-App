import 'package:flutter/material.dart';
import 'package:luxe_fashion/features/auth/screens/register_screen.dart';
import 'package:luxe_fashion/features/common/main_screen.dart';
import 'package:luxe_fashion/shared/widgets/custom_button.dart';
import 'package:luxe_fashion/shared/widgets/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login & Sign Up (v2)'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                'LuxeFashion',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 30),
            const Text('Welcome Back', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text('Please enter your details to sign in', style: TextStyle(color: Colors.black54)),
            const SizedBox(height: 30),
            CustomTextField(label: 'Email Address', controller: emailController),
            const SizedBox(height: 20),
            CustomTextField(label: 'Password', controller: passwordController, isPassword: true),
            const SizedBox(height: 8),
            Align(alignment: Alignment.centerRight, child: TextButton(onPressed: () {}, child: const Text('Forgot password?'))),
            const SizedBox(height: 20),
            CustomButton(
              text: 'SIGN IN',
              onPressed: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainScreen()));
              },
            ),
            const SizedBox(height: 30),
            const Center(child: Text('OR CONTINUE WITH')),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(onPressed: () {}, icon: const Icon(Icons.apple, size: 32)),
                IconButton(onPressed: () {}, icon: const Icon(Icons.g_mobiledata, size: 32)),
                IconButton(onPressed: () {}, icon: const Icon(Icons.facebook, size: 32)),
              ],
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Don't have an account? "),
                TextButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen())),
                  child: const Text('Create Account', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}