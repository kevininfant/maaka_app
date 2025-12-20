import 'dart:async';

class MockAuthDatasource {
  Future<bool> sendOtp(String mobile) async {
    await Future.delayed(const Duration(seconds: 1));
    // Simulate success
    return true;
  }

  Future<bool> verifyOtp(String mobile, String otp) async {
    await Future.delayed(const Duration(seconds: 1));
    // Simulate valid OTP '1234'
    if (otp == '1234') return true;
    return false; // or throw exception
  }

  Future<bool> createMpin(String mpin) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  Future<bool> loginWithMpin(String mpin) async {
    await Future.delayed(const Duration(seconds: 1));
    if (mpin == '1234') return true;
    return false;
  }

  Future<bool> loginWithPassword(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
     // Any password works for mock
    return true;
  }

  Future<bool> register({
    required String fullName,
    required String email,
    required String mobile,
    required String password,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    return true; // Simulate success
  }

  Future<bool> updateProfile({
    String? fullName,
    String? email,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    // Simulate web service call update
    return true;
  }
}
