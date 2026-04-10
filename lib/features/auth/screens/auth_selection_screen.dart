import 'package:flutter/material.dart';
import '../widgets/social_button.dart';
import '../../../widgets/custom_button.dart';
import 'login_screen.dart';
import 'signup_screen.dart';

class AuthSelectionScreen extends StatelessWidget {
  const AuthSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 10),
                // Illustration (Placeholder)
                Image.asset(
                  "assets/images/login.png", // Assuming this is close enough for illustration
                  height: 200,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 40),
                Text(
                  "Let's you in",
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontSize: 48,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 40),
                
                // Social Buttons
                SocialButton(
                  icon: Icon(Icons.facebook, color: Colors.blue[800], size: 28),
                  text: "Continue with Facebook",
                  onPressed: () {},
                ),
                SocialButton(
                  icon: Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: Image.network(
                      "https://upload.wikimedia.org/wikipedia/commons/c/c1/Google_%22G%22_logo.svg",
                      height: 24,
                      errorBuilder: (_, __, ___) => const Icon(Icons.g_mobiledata, color: Colors.red, size: 32),
                    ),
                  ),
                  text: "Continue with Google",
                  onPressed: () {},
                ),
                SocialButton(
                  icon: Icon(Icons.apple, color: isDark ? Colors.white : Colors.black, size: 28),
                  text: "Continue with Apple",
                  onPressed: () {},
                ),
                
                const SizedBox(height: 24),
                
                // Divider
                Row(
                  children: [
                    Expanded(child: Divider(color: isDark ? Colors.grey[800] : Colors.grey[300])),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        "or",
                        style: TextStyle(
                          color: isDark ? Colors.grey[400] : Colors.grey[600],
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Expanded(child: Divider(color: isDark ? Colors.grey[800] : Colors.grey[300])),
                  ],
                ),
                
                const SizedBox(height: 24),
                
                // Sign in with password button
                CustomButton(
                  text: "Sign in with password",
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  },
                  backgroundColor: isDark ? Colors.white : const Color(0xFF1F222B),
                  foregroundColor: isDark ? Colors.black : Colors.white,
                  borderRadius: 40,
                ),
                
                const SizedBox(height: 30),
                
                // Sign up footer
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account? ",
                      style: TextStyle(
                        color: isDark ? Colors.grey[400] : Colors.grey[600],
                        fontSize: 14,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const SignUpScreen()),
                        );
                      },
                      child: Text(
                        "Sign up",
                        style: TextStyle(
                          color: isDark ? Colors.white : Colors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
