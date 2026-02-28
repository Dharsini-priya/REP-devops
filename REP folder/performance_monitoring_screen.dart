import 'dart:math';
import 'package:flutter/material.dart';
import 'monitoring_dashboard_screen.dart'; // ✅ Make sure this file exists

class PerformanceMonitoringScreen extends StatefulWidget {
  const PerformanceMonitoringScreen({super.key});

  @override
  State<PerformanceMonitoringScreen> createState() =>
      _PerformanceMonitoringScreenState();
}

class _PerformanceMonitoringScreenState
    extends State<PerformanceMonitoringScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _captchaController = TextEditingController();

  String _captcha = '';

  // ✅ Example valid credentials
  final String validUsername = 'admin';
  final String validPassword = '12345';

  @override
  void initState() {
    super.initState();
    _generateCaptcha();
  }

  // ✅ Generate random captcha
  void _generateCaptcha() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final rand = Random();
    setState(() {
      _captcha = List.generate(5, (index) => chars[rand.nextInt(chars.length)]).join();
    });
  }

  // ✅ Validate user login
  void _validateLogin() {
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();
    final captchaInput = _captchaController.text.trim().toUpperCase();

    if (username.isEmpty || password.isEmpty || captchaInput.isEmpty) {
      _showMessage('⚠ Please fill all fields', isError: true);
      return;
    }

    if (captchaInput != _captcha) {
      _showMessage('❌ Invalid captcha. Please try again.', isError: true);
      _generateCaptcha();
      _captchaController.clear();
      return;
    }

    if (username == validUsername && password == validPassword) {
      _showMessage('✅ Login successful!');
      Future.delayed(const Duration(milliseconds: 600), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const MonitoringDashboardScreen(),
          ),
        );
      });
    } else {
      _showMessage('❌ Invalid username or password', isError: true);
    }
  }

  // ✅ SnackBar helper
  void _showMessage(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: isError ? Colors.red : Colors.green,
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Performance Monitoring'),
        backgroundColor: Colors.green[700],
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'AGMARKNET PERFORMANCE MONITORING SYSTEM',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 25),

            // ✅ Login Form
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.green.shade700, width: 2),
              ),
              child: Column(
                children: [
                  TextField(
                    controller: _usernameController,
                    decoration: const InputDecoration(
                      labelText: 'Username',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.person),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Password',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.lock),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ✅ Captcha Row
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.green, width: 2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              _captcha,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 3,
                              ),
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.refresh, color: Colors.green),
                        onPressed: _generateCaptcha,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  TextField(
                    controller: _captchaController,
                    decoration: const InputDecoration(
                      labelText: 'Enter Captcha',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.verified_user),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // ✅ Login Button
                  ElevatedButton(
                    onPressed: _validateLogin,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[700],
                      foregroundColor: Colors.white,
                      minimumSize: const Size(160, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'LOGIN',
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),

                  const SizedBox(height: 12),

                  TextButton(
                    onPressed: () {
                      _showMessage('🔐 Forgot password clicked');
                    },
                    child: const Text(
                      'Forgot Password?',
                      style: TextStyle(
                        color: Colors.blue,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
