import 'package:flutter/material.dart';
import '../../../../widgets/custom_button.dart';
import 'reset_password_screen.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  String _otp = "";

  void _onDigitPress(String digit) {
    if (_otp.length < 4) {
      setState(() {
        _otp += digit;
      });
    }
  }

  void _onBackspacePress() {
    if (_otp.isNotEmpty) {
      setState(() {
        _otp = _otp.substring(0, _otp.length - 1);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text(
          "Forgot Password",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 50),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.0),
              child: Text(
                "Code has been send to +1 111 ******99",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 50),
            
            // OTP Display
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (index) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  width: 70,
                  height: 60,
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1F222B) : const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: index < _otp.length ? (isDark ? Colors.white : Colors.black) : (isDark ? Colors.transparent : Colors.grey[200]!),
                      width: index < _otp.length ? 1 : 1,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      index < _otp.length ? _otp[index] : "",
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 50),
            
            const Text(
              "Resend code in 55 s", // Timer UI placeholder
              style: TextStyle(fontSize: 16),
            ),
            
            const Spacer(),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
              child: CustomButton(
                text: "Verify",
                onPressed: _otp.length == 4 ? () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ResetPasswordScreen()),
                  );
                } : () {},
                backgroundColor: isDark ? Colors.white : const Color(0xFF1F222B),
                foregroundColor: isDark ? Colors.black : Colors.white,
                borderRadius: 40,
              ),
            ),
            
            // Custom Numeric Keypad
            _buildKeypad(isDark),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildKeypad(bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _keypadButton("1"),
              _keypadButton("2"),
              _keypadButton("3"),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _keypadButton("4"),
              _keypadButton("5"),
              _keypadButton("6"),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _keypadButton("7"),
              _keypadButton("8"),
              _keypadButton("9"),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _keypadButton("*"),
              _keypadButton("0"),
              _keypadIconButton(Icons.backspace_outlined),
            ],
          ),
        ],
      ),
    );
  }

  Widget _keypadButton(String text) {
    return InkWell(
      onTap: () => _onDigitPress(text),
      child: Container(
        width: 80,
        height: 60,
        alignment: Alignment.center,
        child: Text(
          text,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _keypadIconButton(IconData icon) {
    return InkWell(
      onTap: _onBackspacePress,
      child: Container(
        width: 80,
        height: 60,
        alignment: Alignment.center,
        child: Icon(icon, size: 28),
      ),
    );
  }
}
