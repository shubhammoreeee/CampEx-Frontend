import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import '../../../../widgets/custom_button.dart';
import '../../controllers/auth_controller.dart';
import 'congratulation_screen.dart';

class FillProfileScreen extends ConsumerStatefulWidget {
  const FillProfileScreen({super.key});

  @override
  ConsumerState<FillProfileScreen> createState() => _FillProfileScreenState();
}

class _FillProfileScreenState extends ConsumerState<FillProfileScreen> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  String? _selectedGender;
  File? _image;
  final ImagePicker _picker = ImagePicker();
  DateTime? _rawDob;

  @override
  void dispose() {
    _fullNameController.dispose();
    _usernameController.dispose();
    _dobController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  void _handleContinue() async {
    // Prevent double-tap
    final currentState = ref.read(authControllerProvider);
    if (currentState.isLoading) return;

    final name = _fullNameController.text.trim();
    final username = _usernameController.text.trim();
    final phone = _phoneController.text.trim();
    final gender = _selectedGender;
    final dob = _rawDob != null ? "${_rawDob!.year}-${_rawDob!.month.toString().padLeft(2, '0')}-${_rawDob!.day.toString().padLeft(2, '0')}" : "";

    if (name.isEmpty || username.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in required fields')),
      );
      return;
    }

    final profileData = {
      "name": name,
      "username": username,
      "phone": phone,
      "gender": gender ?? "Male",
      "dateOfBirth": dob,
    };

    if (_image == null) {
      profileData["imageUrl"] = "https://picsum.photos/200/300"; // Safe default
    }

    await ref.read(authControllerProvider.notifier).updateProfile(
          profileData,
          imageFile: _image,
        );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final authState = ref.watch(authControllerProvider);

    // Listen for completion
    ref.listen(authControllerProvider, (previous, next) {
      if (previous?.isLoading == true && !next.isLoading && !next.hasError) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            opaque: false,
            pageBuilder: (_, __, ___) => const CongratulationScreen(),
          ),
        );
      } else if (next.hasError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.error.toString())),
        );
      }
    });

    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text(
          "Fill Your Profile",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Center(
              child: Stack(
                children: [
                  GestureDetector(
                    onTap: _pickImage,
                    child: CircleAvatar(
                      radius: 60,
                      backgroundColor: isDark ? Colors.grey[800] : Colors.grey[200],
                      backgroundImage: _image != null ? FileImage(_image!) : null,
                      child: _image == null
                          ? Icon(
                              Icons.person,
                              size: 80,
                              color: isDark ? Colors.grey[400] : Colors.grey[400],
                            )
                          : null,
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.edit,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            _buildTextField(
              controller: _fullNameController,
              hintText: "Full Name",
              isDark: isDark,
            ),
            const SizedBox(height: 20),
            _buildTextField(
              controller: _usernameController,
              hintText: "Username",
              isDark: isDark,
            ),
            const SizedBox(height: 20),
            _buildTextField(
              controller: _dobController,
              hintText: "Date of Birth",
              suffixIcon: Icons.calendar_today_outlined,
              isDark: isDark,
              onTap: () async {
                DateTime? pickedDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(1900),
                  lastDate: DateTime.now(),
                );
                if (pickedDate != null) {
                  setState(() {
                    _rawDob = pickedDate;
                    _dobController.text = "${pickedDate.month}/${pickedDate.day}/${pickedDate.year}";
                  });
                }
              },
            ),
            const SizedBox(height: 20),
            _buildPhoneField(isDark),
            const SizedBox(height: 20),
            _buildGenderDropdown(isDark),
            const SizedBox(height: 40),
            
            authState.maybeWhen(
              loading: () => const CircularProgressIndicator(),
              orElse: () => CustomButton(
                text: "Continue",
                onPressed: _handleContinue,
                backgroundColor: isDark ? Colors.white : const Color(0xFF1F222B),
                foregroundColor: isDark ? Colors.black : Colors.white,
                borderRadius: 40,
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required bool isDark,
    IconData? suffixIcon,
    VoidCallback? onTap,
  }) {
    return TextField(
      controller: controller,
      readOnly: onTap != null,
      onTap: onTap,
      decoration: InputDecoration(
        hintText: hintText,
        suffixIcon: suffixIcon != null ? Icon(suffixIcon, color: Colors.grey) : null,
        fillColor: isDark ? const Color(0xFF1F222B) : const Color(0xFFF5F5F5),
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildPhoneField(bool isDark) {
    return IntlPhoneField(
      controller: _phoneController,
      decoration: InputDecoration(
        hintText: 'Phone Number',
        fillColor: isDark ? const Color(0xFF1F222B) : const Color(0xFFF5F5F5),
        filled: true,
        counterText: "",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
      initialCountryCode: 'US',
      onChanged: (phone) {},
      dropdownIconPosition: IconPosition.trailing,
      dropdownDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
      ),
    );
  }

  Widget _buildGenderDropdown(bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1F222B) : const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedGender,
          hint: const Text("Gender", style: TextStyle(color: Colors.grey)),
          isExpanded: true,
          icon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
          style: TextStyle(color: isDark ? Colors.white : Colors.black),
          items: ["Male", "Female", "Other"].map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
          onChanged: (val) {
            setState(() {
              _selectedGender = val;
            });
          },
        ),
      ),
    );
  }
}
