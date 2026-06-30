import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:k99x/core/common_provider.dart';
import 'package:k99x/core/routes/router.gr.dart';
import 'package:k99x/core/widgets/appcolors.dart';
import 'package:k99x/core/widgets/common_textfield.dart';

@AutoRoute()
class SignInPage extends ConsumerStatefulWidget {
  const SignInPage({super.key});

  @override
  ConsumerState<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends ConsumerState<SignInPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isSmall = width < 380;

    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(15),
            child: Container(
              padding: const EdgeInsets.only(top: 12, bottom: 12),
              width: double.infinity,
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
              child: Column(
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      PulseDot(),
                      SizedBox(width: 5),
                      Text(
                        'SECURE SIGN IN',
                        style: TextStyle(
                          color: AppColors.orange,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 3,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    'WELCOME BACK',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: isSmall ? 20 : 22,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Enter your mobile number to continue',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.bluishGrey,
                      fontSize: isSmall ? 13 : 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Divider(height: 1, color: Color(0xffE4E8F0)),
                  const SizedBox(height: 10),
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        Container(
                          height: 50,
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: const Color(0xffEEF2FA),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: TabBar(
                            controller: _tabController,
                            dividerColor: Colors.transparent,
                            indicatorSize: TabBarIndicatorSize.tab,
                            indicator: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            labelColor: AppColors.primary,
                            unselectedLabelColor: AppColors.bluishGrey,
                            labelStyle: TextStyle(
                              fontSize: isSmall ? 14 : 15,
                              fontWeight: FontWeight.w800,
                            ),
                            unselectedLabelStyle: TextStyle(
                              fontSize: isSmall ? 14 : 15,
                              fontWeight: FontWeight.w700,
                            ),
                            tabs: const [
                              Tab(text: 'OTP'),
                              Tab(text: 'Password'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),
                        SizedBox(
                          height: isSmall ? 300 : 410,
                          child: TabBarView(
                            controller: _tabController,
                            children: [
                              OTPTab(
                                onUsePassword: () =>
                                    _tabController.animateTo(1),
                              ),
                              PasswordTab(
                                onUseOtp: () => _tabController.animateTo(0),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1, color: Color(0xffE4E8F0)),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.verified_outlined,
                          color: AppColors.orange),
                      Text(
                        'Trusted by ',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.bluishGrey,
                          fontSize: isSmall ? 12 : 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '12,000+',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: isSmall ? 12 : 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        ' car sellers across India',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.bluishGrey,
                          fontSize: isSmall ? 12 : 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class OTPTab extends ConsumerStatefulWidget {
  final VoidCallback onUsePassword;

  const OTPTab({super.key, required this.onUsePassword});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _OTPTabState();
}

class _OTPTabState extends ConsumerState<OTPTab> {
  final TextEditingController _controller = TextEditingController();
  bool agreeTerms = false;
  @override
  Widget build(BuildContext context) {
    final route = ref.read(routeService);
    final width = MediaQuery.of(context).size.width;
    final isSmall = width < 380;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonTextField(
          label: 'MOBILE NUMBER',
          hint: 'Enter 10-digit number',
          controller: _controller,
        ),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Transform.scale(
              scale: 1.1,
              child: Checkbox(
                value: agreeTerms,
                activeColor: AppColors.orange,
                checkColor: Colors.white,
                side: const BorderSide(
                  color: Color(0xffD6DCE8),
                  width: 1.5,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
                onChanged: (value) {
                  setState(() {
                    agreeTerms = value!;
                  });
                },
              ),
            ),
            const SizedBox(width: 4),
            const Text(
              "I agree to the ",
              style: TextStyle(
                color: AppColors.bluishGrey,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            GestureDetector(
              onTap: () {
                // Open Terms & Privacy Policy
              },
              child: const Text(
                "Terms & Privacy Policy",
                style: TextStyle(
                  color: AppColors.orange,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          height: 45,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.orange,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: () {},
            icon: const Icon(Icons.flash_on_rounded, size: 26),
            label: Text(
              'Continue with OTP',
              style: TextStyle(
                fontSize: isSmall ? 17 : 18,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
        const SizedBox(height: 22),
        Center(
          child: Wrap(
            alignment: WrapAlignment.center,
            children: [
              const Text(
                'Prefer password login? ',
                style: TextStyle(
                  color: AppColors.bluishGrey,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              GestureDetector(
                onTap: widget.onUsePassword,
                child: const Text(
                  'Use Password',
                  style: TextStyle(
                    color: AppColors.orange,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: Wrap(
            alignment: WrapAlignment.center,
            children: [
              const Text(
                'Dont have an account? ',
                style: TextStyle(
                  color: AppColors.bluishGrey,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              GestureDetector(
                onTap: () => route.push(const SignUpRoute(), context),
                child: const Text(
                  'Register',
                  style: TextStyle(
                    color: AppColors.orange,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const Center(
          child: Text(
            '🔒 Secured with 256-bit SSL encryption',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.bluishGrey,
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class PasswordTab extends ConsumerStatefulWidget {
  final VoidCallback onUseOtp;
  const PasswordTab({super.key, required this.onUseOtp});

  @override
  ConsumerState<PasswordTab> createState() => _PasswordTabState();
}

class _PasswordTabState extends ConsumerState<PasswordTab> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool rememberMe = false;
  bool obscurePassword = true;

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final route = ref.read(routeService);
    final width = MediaQuery.of(context).size.width;
    final isSmall = width < 380;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonTextField(
          label: 'USERNAME/MOBILE',
          hint: 'Enter your username/mobile',
          controller: usernameController,
          prefixIcon: const Icon(
            Icons.person_outline,
            color: AppColors.bluishGrey,
            size: 16,
          ),
        ),
        const SizedBox(height: 16),
        CommonTextField(
          label: 'PASSWORD',
          hint: 'Enter your password',
          controller: passwordController,
          prefixIcon: const Icon(
            Icons.lock_outline,
            color: AppColors.bluishGrey,
            size: 16,
          ),
          obscureText: obscurePassword,
          suffixIcon: IconButton(
            icon: Icon(
              obscurePassword
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              color: AppColors.bluishGrey,
            ),
            onPressed: () {
              setState(() {
                obscurePassword = !obscurePassword;
              });
            },
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: Checkbox(
                value: rememberMe,
                activeColor: AppColors.orange,
                checkColor: Colors.white,
                side: const BorderSide(
                  color: Color(0xffC8D0E0),
                  width: 1.5,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
                onChanged: (value) {
                  setState(() {
                    rememberMe = value ?? false;
                  });
                },
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'Remember me',
              style: TextStyle(
                color: AppColors.bluishGrey,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {},
              child: const Text(
                'Forgot password?',
                style: TextStyle(
                  color: AppColors.bluishGrey,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          height: 45,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.orange,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: () {},
            icon: const Icon(Icons.login_rounded, size: 24),
            label: Text(
              'Sign In',
              style: TextStyle(
                fontSize: isSmall ? 17 : 18,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
        const SizedBox(height: 22),
        Center(
          child: GestureDetector(
            onTap: widget.onUseOtp,
            child: const Text.rich(
              TextSpan(
                text: 'Use OTP instead? ',
                style: TextStyle(
                  color: AppColors.bluishGrey,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
                children: [
                  TextSpan(
                    text: 'Sign in with OTP',
                    style: TextStyle(
                      color: AppColors.orange,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: Wrap(
            alignment: WrapAlignment.center,
            children: [
              const Text(
                'Dont have an account? ',
                style: TextStyle(
                  color: AppColors.bluishGrey,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              GestureDetector(
                onTap: () => route.push(const SignUpRoute(), context),
                child: const Text(
                  'Register',
                  style: TextStyle(
                    color: AppColors.orange,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const Center(
          child: Text(
            '🔒 Secured with 256-bit SSL encryption',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.bluishGrey,
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class PulseDot extends StatefulWidget {
  const PulseDot({super.key});

  @override
  State<PulseDot> createState() => _PulseDotState();
}

class _PulseDotState extends State<PulseDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 18,
      height: 18,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, __) {
          final progress = _controller.value;

          return Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 7 + (progress * 10),
                height: 7 + (progress * 10),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.orange.withOpacity(
                    0.35 * (1 - progress),
                  ),
                ),
              ),
              Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                  color: AppColors.orange,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
