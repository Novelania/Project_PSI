import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscurePassword = true;

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 700;

          return Row(
            children: [
              if (!isMobile)
                Expanded(
                  flex: 5,
                  child: Container(
                    color: const Color(0xFF302019),
                    padding: const EdgeInsets.all(55),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.coffee_rounded,
                          size: 75,
                          color: Color(0xFFD8BFA3),
                        ),
                        const SizedBox(height: 30),
                        const Text(
                          'COFFEE\nSWIFT.',
                          style: TextStyle(
                            fontSize: 55,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFF7F1E8),
                            height: 1.1,
                            letterSpacing: 3,
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'Smart Coffee Shop\nManagement System',
                          style: TextStyle(
                            fontSize: 19,
                            color: Color(0xFFD8BFA3),
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 45),
                        Container(
                          width: 80,
                          height: 4,
                          color: const Color(0xFFD8BFA3),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'Fast Service. Better Coffee.',
                          style: TextStyle(
                            color: Color(0xFFD8BFA3),
                            fontSize: 15,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              Expanded(
                flex: 5,
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(30),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 400),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (isMobile) ...[
                            const Icon(
                              Icons.coffee_rounded,
                              size: 55,
                              color: Color(0xFF75452E),
                            ),
                            const SizedBox(height: 15),
                            const Text(
                              'COFFEE SWIFT',
                              style: TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF302019),
                              ),
                            ),
                            const SizedBox(height: 35),
                          ],

                          const Text(
                            'Welcome Back!',
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF302019),
                            ),
                          ),

                          const SizedBox(height: 10),

                          const Text(
                            'Silakan login untuk mengakses dashboard admin.',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.black54,
                            ),
                          ),

                          const SizedBox(height: 35),

                          const Text(
                            'Username',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF302019),
                            ),
                          ),

                          const SizedBox(height: 10),

                          TextField(
                            controller: usernameController,
                            keyboardType: TextInputType.text,
                            decoration: InputDecoration(
                              hintText: 'Masukkan username',
                              prefixIcon: const Icon(Icons.person_outline),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),

                          const SizedBox(height: 22),

                          const Text(
                            'Password',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF302019),
                            ),
                          ),

                          const SizedBox(height: 10),

                          TextField(
                            controller: passwordController,
                            obscureText: obscurePassword,
                            decoration: InputDecoration(
                              hintText: 'Masukkan password',
                              prefixIcon: const Icon(Icons.lock_outline),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  obscurePassword
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                ),
                                onPressed: () {
                                  setState(() {
                                    obscurePassword = !obscurePassword;
                                  });
                                },
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),

                          const SizedBox(height: 30),

                          SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF75452E),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Login akan dihubungkan ke Laravel API.',
                                    ),
                                  ),
                                );
                              },
                              child: const Text(
                                'LOGIN',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 2,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 35),

                          const Center(
                            child: Text(
                              '© 2026 Coffee Swift. All rights reserved.',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.black45,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
