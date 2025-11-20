import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isVendor = false;
  final _usernameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final primary = const Color(0xFF4CAF50);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fresh Cart Login'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 12),
            // User type toggle
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ChoiceChip(
                  label: const Text('Customer'),
                  selected: !isVendor,
                  onSelected: (v) => setState(() => isVendor = !v),
                ),
                const SizedBox(width: 12),
                ChoiceChip(
                  label: const Text('Vendor'),
                  selected: isVendor,
                  onSelected: (v) => setState(() => isVendor = v),
                ),
              ],
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _usernameCtrl,
              decoration: const InputDecoration(labelText: 'Username'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passwordCtrl,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Password',
                suffix: GestureDetector(
                  onTap: () {
                    // Placeholder for forgot password
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Forgot password flow')));
                  },
                  child: const Text('Forgot?', style: TextStyle(color: Colors.blue)),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (isVendor) {
                  Navigator.pushReplacementNamed(context, '/vendor_dashboard');
                } else {
                  Navigator.pushReplacementNamed(context, '/home');
                }
              },
              child: const Text('Login'),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Create account flow'))),
              child: const Text('Create Account'),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Google login not implemented'))),
              icon: Image.network('https://upload.wikimedia.org/wikipedia/commons/5/53/Google_%22G%22_Logo.svg', height: 20, width: 20),
              label: const Text('Login with Google'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}
