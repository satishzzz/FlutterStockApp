import 'package:flutter/material.dart';

import '../widgets/AppButton.dart';
import '../widgets/AppEditText.dart';
import '../widgets/AppText.dart';

class NotificationScreen extends StatefulWidget {
  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  Text('Notification')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppText(text: 'Welcome Back!', fontSize: 24, fontWeight: FontWeight.bold),
            const SizedBox(height: 16),

            AppEditText(
              controller: _emailController,
              hintText: 'Email',
              prefixIcon: Icons.email,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),

            AppEditText(
              controller: _passwordController,
              hintText: 'Password',
              prefixIcon: Icons.lock,
              obscureText: true,
            ),
            const SizedBox(height: 24),

            AppButton(
              label: 'Login',
              onPressed: () {
                final email = _emailController.text.trim();
                final password = _passwordController.text;

                if (email.isNotEmpty && password.isNotEmpty) {
                } else {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text('Please enter email and password')));
                }
              },
            ),
            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const AppText(text: "Don't have an account?"),
                TextButton(
                  onPressed: () {},
                  child: const AppText(text: 'Sign up', fontWeight: FontWeight.bold, color: Colors.blue),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
