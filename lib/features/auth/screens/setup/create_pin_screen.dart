import 'package:flutter/material.dart';
import '../../../../widgets/custom_button.dart';
import 'fingerprint_screen.dart';

class CreatePinScreen extends StatefulWidget {
  const CreatePinScreen({super.key});

  @override
  State<CreatePinScreen> createState() => _CreatePinScreenState();
}

class _CreatePinScreenState extends State<CreatePinScreen> {
  String _pin = "";

  void _onDigitPress(String digit) {
    if (_pin.length < 4) {
      setState(() {
        _pin += digit;
      });
    }
  }

  void _onBackspacePress() {
    if (_pin.isNotEmpty) {
      setState(() {
        _pin = _pin.substring(0, _pin.length - 1);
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
          "Create New PIN",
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
                "Add a PIN number to make your account more secure.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 50),
            
            // PIN Display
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
                      color: index < _pin.length ? (isDark ? Colors.white : Colors.black) : Colors.transparent,
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: index < _pin.length
                        ? Container(
                            width: 16,
                            height: 16,
                            decoration: BoxDecoration(
                              color: isDark ? Colors.white : Colors.black,
                              shape: BoxShape.circle,
                            ),
                          )
                        : null,
                  ),
                );
              }),
            ),
            const Spacer(),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
              child: CustomButton(
                text: "Continue",
                onPressed: _pin.length == 4 ? () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const FingerprintScreen()),
                  );
                } : () {},
                backgroundColor: isDark ? Colors.white : const Color(0xFF1F222B),
                foregroundColor: isDark ? Colors.black : Colors.white,
                borderRadius: 40,
                // opacity: _pin.length == 4 ? 1.0 : 0.5, // Check CustomButton props if it supports opacity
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
