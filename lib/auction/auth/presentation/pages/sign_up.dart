import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:k99x/auction/auth/presentation/widgets/otp_dialog.dart';
import 'package:k99x/core/common_provider.dart';
import 'package:k99x/core/routes/router.gr.dart';
import 'package:k99x/core/widgets/appcolors.dart';
import 'package:k99x/core/widgets/common_textfield.dart';

@AutoRoute()
class SignUpPage extends ConsumerStatefulWidget {
  const SignUpPage({super.key});

  @override
  ConsumerState<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends ConsumerState<SignUpPage> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final pincodeController = TextEditingController();

  String? selectedState;
  String? selectedCity;
  String? registrationType;

  final states = ['Tamil Nadu', 'Kerala', 'Karnataka'];
  final cities = ['Chennai', 'Coimbatore', 'Madurai'];
  final types = ['Dealer', 'Individual', 'Valuator', 'Partner'];
  final _formKey = GlobalKey<FormState>();
  bool isFormValid = false;
  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    pincodeController.dispose();
    super.dispose();
  }

  void _showOtpDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return OtpVerifyDialog(
          phoneNumber: phoneController.text.trim(),
          onVerified: (otp) {
            Navigator.pop(context);
            // call verify otp API here
            debugPrint("OTP: $otp");
          },
        );
      },
    );
  }

  void _validateForm() {
    final valid = _formKey.currentState?.validate() ?? false;

    setState(() {
      isFormValid = valid &&
          selectedState != null &&
          selectedCity != null &&
          registrationType != null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final route = ref.read(routeService);
    final isSmall = MediaQuery.of(context).size.width < 380;

    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(15),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xffF8FAFE),
                borderRadius: BorderRadius.circular(34),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.13),
                    blurRadius: 35,
                    offset: const Offset(0, 18),
                  ),
                ],
              ),
              child: Form(
                key: _formKey,
                onChanged: _validateForm,
                child: Column(
                  children: [
                    const Text(
                      'Create Your Account',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Fill in the details below to get started.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.bluishGrey,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 26),
                    CommonTextField(
                      label: 'First Name',
                      hint: 'First Name',
                      controller: firstNameController,
                      isRequired: true,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'First name is required';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    CommonTextField(
                      label: 'Last Name',
                      hint: 'Last Name',
                      controller: lastNameController,
                      isRequired: true,
                    ),
                    const SizedBox(height: 16),
                    CommonTextField(
                      label: 'Phone Number',
                      hint: 'Phone Number',
                      controller: phoneController,
                      isRequired: true,
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Phone number is required';
                        }
                        if (value.trim().length != 10) {
                          return 'Enter valid 10-digit phone number';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    CommonTextField(
                      label: 'Email ID',
                      hint: 'Email ID (Optional)',
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    _CustomDropdown(
                      label: 'State',
                      value: selectedState,
                      hint: 'Select State',
                      items: states,
                      onChanged: (value) {
                        setState(() {
                          selectedState = value;
                        });
                        _validateForm();
                      },
                    ),
                    const SizedBox(height: 16),
                    _CustomDropdown(
                      label: 'City',
                      value: selectedCity,
                      hint: 'Select',
                      items: cities,
                      onChanged: (value) {
                        setState(() {
                          selectedCity = value;
                        });
                        _validateForm();
                      },
                    ),
                    const SizedBox(height: 16),
                    CommonTextField(
                      label: 'Pincode',
                      hint: 'Pincode',
                      controller: pincodeController,
                      isRequired: true,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Pincode is required';
                        }
                        if (value.trim().length != 6) {
                          return 'Enter valid 6-digit pincode';
                        }
                        return null;
                      },
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(6),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _CustomDropdown(
                      label: 'Registration Type',
                      value: registrationType,
                      hint: 'Select',
                      items: types,
                      onChanged: (value) {
                        setState(() {
                          registrationType = value;
                        });
                        _validateForm();
                      },
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isFormValid
                                ? AppColors.orange
                                : AppColors.orange.withOpacity(0.45),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          onPressed: isFormValid
                              ? () {
                                  if (_formKey.currentState!.validate()) {
                                    _showOtpDialog();
                                  }
                                }
                              : null,
                          child: Text(
                            'VERIFY PHONE',
                            style: TextStyle(
                              fontSize: isSmall ? 15 : 16,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 2,
                            ),
                          ),
                        )),
                    const SizedBox(height: 22),
                    GestureDetector(
                      onTap: () {
                        route.pushAndRemoveUntil(const SignInRoute(), context);
                      },
                      child: const Text.rich(
                        TextSpan(
                          text: 'Already have an account? ',
                          style: TextStyle(
                            color: AppColors.bluishGrey,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                          children: [
                            TextSpan(
                              text: 'Login',
                              style: TextStyle(
                                color: AppColors.orange,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CustomDropdown extends StatelessWidget {
  final String label;
  final String hint;
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _CustomDropdown({
    required this.label,
    required this.hint,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: '$label *',
        labelStyle: const TextStyle(
          color: AppColors.orange,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
        filled: true,
        fillColor: const Color(0xffF7F9FD),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: Color(0xffC9D3E7),
            width: 1.4,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: AppColors.primary,
            width: 1.5,
          ),
        ),
      ),
      hint: Text(
        hint,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 16,
        ),
      ),
      icon: const Icon(Icons.keyboard_arrow_down_rounded),
      items: items.map((item) {
        return DropdownMenuItem<String>(
          value: item,
          child: Text(item),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}
