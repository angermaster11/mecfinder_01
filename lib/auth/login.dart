import 'package:flutter/material.dart';
import 'otp.dart';
import '../core/network/exceptions.dart';
import '../auth/data/auth_api.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController _phoneController = TextEditingController();
  final AuthApi authApi = AuthApi();

  Future<void> sendOTP() async {
  final raw = _phoneController.text.trim();
  print("RAW: $raw");

  if (raw.length != 10) {
    print("Invalid phone");
    return;
  }

  final phone = "+91$raw";
  print("FULL PHONE: $phone");

  try {
    final res = await authApi.sendOtp(phone);
    print("OTP Sent: $res");

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => OTP(phone: phone),
      ),
    );
  } catch (e) {
    print("Error: $e");
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F9FC),

      body: Column(
        children: [

          // HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 95, bottom: 55),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xff0061FF), Color(0xff2BC0E4)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
            child: Column(
              children: const [
                Icon(Icons.handyman, color: Colors.white, size: 50),
                SizedBox(height: 12),
                Text(
                  "MecFinder",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Your Trusted Mechanic Service",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          // MAIN CONTENT
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    "Welcome Back",
                    style: TextStyle(
                      color: Color(0xff0D0D16),
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    "Sign in to continue",
                    style: TextStyle(
                      color: Color(0xff6E7C8A),
                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(height: 32),

                  const Text(
                    "Phone Number",
                    style: TextStyle(
                      color: Color(0xff0D0D16),
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // INPUT
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xffD5DFEA)),
                    ),
                    child: Row(
                      children: [
                        const Text(
                          "+91",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xff0D0D16),
                          ),
                        ),

                        Container(
                          height: 24,
                          width: 1,
                          margin: const EdgeInsets.symmetric(horizontal: 12),
                          color: const Color(0xffD5DFEA),
                        ),

                        Expanded(
                          child: TextField(
                            controller: _phoneController,
                            keyboardType: TextInputType.phone,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Color(0xff0D0D16),
                            ),
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: "Enter mobile number",
                              hintStyle: TextStyle(
                                color: Color(0xff9BA7B5),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 38),

                  // BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: Container(
                      height: 55,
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
                        onPressed: sendOTP,
                        child: const Text(
                          "Send OTP",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),

                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
