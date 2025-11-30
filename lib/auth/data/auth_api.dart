import '../../../core/network/api_client.dart';
import '../../../core/network/endpoints.dart';

class AuthApi {
  final ApiClient _client = ApiClient();

  // -----------------------
  // SEND OTP
  // -----------------------
  Future<Map<String, dynamic>> sendOtp(String phone) {
    print(phone);
    return _client.post(
      Endpoints.sendOtp,
      {"phone": phone},
    );
  }

  // -----------------------
  // VERIFY OTP
  // -----------------------
  Future<Map<String, dynamic>> verifyOtp(String phone, String otp) {
    return _client.post(
      Endpoints.verifyOtp,
      {
        "phone": phone,
        "otp": otp,
      },
    );
  }
}
