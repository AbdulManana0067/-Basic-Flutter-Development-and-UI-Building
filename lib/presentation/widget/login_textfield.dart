import 'package:flutter/material.dart';
import 'package:developerhubwaak1/presentation/pages/home_page.dart';

class LoginTextfield extends StatefulWidget {
  const LoginTextfield({super.key});

  @override
  State<LoginTextfield> createState() => _LoginTextfieldState();
}

class _LoginTextfieldState extends State<LoginTextfield> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Email validator function
  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return '⚠️ Email is required';
    }
    // Basic email regex pattern
    const emailPattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
    if (!RegExp(emailPattern).hasMatch(value)) {
      return '❌ Please enter a valid email address';
    }
    return null;
  }

  // Password validator function
  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return '⚠️ Password is required';
    }
    final List<String> errors = [];

    if (value.length < 6) {
      errors.add('• At least 6 characters');
    }
    if (!value.contains(RegExp(r'[A-Z]'))) {
      errors.add('• One uppercase letter');
    }
    if (!value.contains(RegExp(r'[0-9]'))) {
      errors.add('• One number');
    }

    if (errors.isNotEmpty) {
      return '❌ Password needs:\n${errors.join('\n')}';
    }
    return null;
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Email field with validator
          TextFormField(
            controller: _emailController,
            validator: _validateEmail,
            decoration: InputDecoration(
              labelText: 'Email',
              hintText: 'Enter your email',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(width: 2),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Colors.red, width: 2),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Colors.red, width: 2.5),
              ),
              prefixIcon: const Icon(Icons.email_outlined),
              errorMaxLines: 2,
              filled: true,
              fillColor: Colors.grey.withOpacity(0.05),
            ),
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 15),
          // Password field with validator
          TextFormField(
            controller: _passwordController,
            validator: _validatePassword,
            obscureText: true,
            decoration: InputDecoration(
              labelText: 'Password',
              hintText: 'Enter your password',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(width: 2),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Colors.red, width: 2),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Colors.red, width: 2.5),
              ),
              prefixIcon: const Icon(Icons.lock_outline),
              errorMaxLines: 5,
              filled: true,
              fillColor: Colors.grey.withOpacity(0.05),
            ),
            textInputAction: TextInputAction.done,
          ),
          const SizedBox(height: 24),
          // Login button
          FilledButton(
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 14),
            ),
            onPressed: () {
              // Validate form before submitting
              if (_formKey.currentState?.validate() ?? false) {
                // Form is valid; proceed with login
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Login successful!')),
                );
                // Navigate to home page
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => const HomePage()),
                  (route) => false,
                );
              }
            },
            child: const Text('Login'),
          ),
        ],
      ),
    );
  }
}
