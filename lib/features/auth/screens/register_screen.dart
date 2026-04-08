import 'package:flutter/material.dart';

import 'package:luxe_fashion/features/common/main_screen.dart';
import 'package:luxe_fashion/shared/widgets/custom_button.dart';
import 'package:luxe_fashion/shared/widgets/custom_text_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register (v2)'), centerTitle: true),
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
            const SizedBox(height: 20),
            const Text(
              'Join LuxeFashion',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text(
              'Elevate your style with curated luxury collections',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 30),
            CustomTextField(label: 'Full Name', controller: nameController),
            const SizedBox(height: 20),
            CustomTextField(
              label: 'Email Address',
              controller: emailController,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: 'Password',
              controller: passwordController,
              isPassword: true,
            ),
            const SizedBox(height: 30),
            CustomButton(
              text: 'CREATE ACCOUNT',
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const MainScreen()),
                );
              },
            ),
            const SizedBox(height: 20),
            const Center(child: Text('OR CONTINUE WITH')),
            const SizedBox(height: 20),
            const Center(
              child: Text(
                'Google',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Already have an account? '),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Sign in',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
