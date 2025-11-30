import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sms_autofill/sms_autofill.dart';

import '../auth/data/auth_api.dart';
import 'success.dart';
import '../core/storage/auth_storage.dart';

class OTP extends StatefulWidget {
  final String phone;

  const OTP({super.key, required this.phone});

  @override
  State<OTP> createState() => _OTPState();
}

class _OTPState extends State<OTP> with SingleTickerProviderStateMixin {
  final List<TextEditingController> _controllers =
      List.generate(4, (index) => TextEditingController());

  final AuthApi authApi = AuthApi();

  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  Timer? _timer;
  int _timeLeft = 30;
  bool _canResend = false;

  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();

    _startTimer();
    _startListeningForOTP();

    _shakeController =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 400));

    _shakeAnimation = Tween<double>(begin: 0, end: 10)
        .chain(CurveTween(curve: Curves.elasticIn))
        .animate(_shakeController);
  }

  @override
  void dispose() {
    _shakeController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _startListeningForOTP() async {
    await SmsAutoFill().listenForCode;
  }

  void _startTimer() {
    _timeLeft = 30;
    _canResend = false;

    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_timeLeft == 0) {
        setState(() => _canResend = true);
        _timer?.cancel();
      } else {
        setState(() => _timeLeft--);
      }
    });
  }

  void _shake() {
    _shakeController.forward(from: 0);
  }

  void _handlePaste(String value) {
    if (value.length == 4) {
      for (int i = 0; i < 4; i++) {
        _controllers[i].text = value[i];
      }
      FocusScope.of(context).unfocus();
    }
  }

  Future<void> _verifyOTP() async {
  final otp = _controllers.map((c) => c.text).join();

  if (otp.length != 4) {
    _shake();
    return;
  }

  setState(() {
    _isLoading = true;
    _errorMessage = null;
  });

  try {
    final response = await authApi.verifyOtp(widget.phone, otp);

    // Extract token
    final token = response["token"];
    if (token != null) {
      await AuthStorage.saveToken(token);
    }

    setState(() => _isLoading = false);

    // Show premium success alert
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Login successful!"),
        backgroundColor: Colors.green,
      ),
    );

    // Because user is logged in → do NOT show success page
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const SuccessScreen()),
    );

  } catch (e) {
    _shake();

    setState(() {
      _isLoading = false;
    });

    // Premium UI alert
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Invalid OTP! Please try again."),
        backgroundColor: Colors.red,
      ),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F9FC),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 85, bottom: 50),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xff0061FF),
                  Color(0xff2BC0E4),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
            child: Column(
              children: [

                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 18),
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.arrow_back_ios_new,
                              size: 20, color: Colors.white),
                          SizedBox(width: 2),
                          Text(
                            "Back",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  "Verify OTP",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  "Code sent to ${widget.phone}",
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 50),

          if (_errorMessage != null)
            Center(
              child: Text(
                _errorMessage!,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

          const SizedBox(height: 20),

          AnimatedBuilder(
            animation: _shakeController,
            builder: (_, child) {
              return Transform.translate(
                offset: Offset(_shakeAnimation.value, 0),
                child: child,
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: SizedBox(
                    width: 60,
                    height: 60,
                    child: TextField(
                      controller: _controllers[index],
                      autofocus: index == 0,
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Color(0xff0D0D16),
                      ),
                      decoration: InputDecoration(
                        counterText: "",
                        filled: true,
                        fillColor: Colors.white,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Color(0xffCDD6E1),
                            width: 1.2,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Color(0xff0061FF),
                            width: 1.4,
                          ),
                        ),
                      ),
                      onChanged: (value) {
                        if (value.isNotEmpty && index < 3) {
                          FocusScope.of(context).nextFocus();
                        }
                        if (value.isEmpty && index > 0) {
                          FocusScope.of(context).previousFocus();
                        }
                        if (value.length > 1) _handlePaste(value);
                      },
                    ),
                  ),
                );
              }),
            ),
          ),

          const SizedBox(height: 40),

          Center(
            child: _canResend
                ? GestureDetector(
                    onTap: () => _startTimer(),
                    child: const Text(
                      "Resend OTP",
                      style: TextStyle(
                        color: Color(0xff0061FF),
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  )
                : Text(
                    "Resend in $_timeLeft sec",
                    style: const TextStyle(
                      color: Color(0xff6E7C8A),
                      fontSize: 15,
                    ),
                  ),
          ),

          const SizedBox(height: 55),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xff2BC0E4),
                      Color(0xff57D5F1),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: _isLoading ? null : _verifyOTP,
                  child: _isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          "Verify & Continue",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
