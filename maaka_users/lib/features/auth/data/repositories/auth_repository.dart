import '../datasources/mock_auth_datasource.dart';

class AuthRepository {
  final MockAuthDatasource listSource;

  AuthRepository(this.listSource);

  Future<void> sendOtp(String mobileNumber) async {
    await listSource.sendOtp(mobileNumber);
  }

  Future<bool> verifyOtp(String mobile, String otp) async {
    return await listSource.verifyOtp(mobile, otp);
  }

  Future<bool> setMpin(String mpin) async {
    return await listSource.createMpin(mpin);
  }
  
  Future<bool> loginMpin(String mpin) async {
    return await listSource.loginWithMpin(mpin);
  }

  Future<bool> register({
    required String fullName,
    required String email,
    required String mobile,
    required String password,
  }) async {
    return await listSource.register(
      fullName: fullName,
      email: email,
      mobile: mobile,
      password: password,
    );
  }

  Future<bool> updateProfile({String? fullName, String? email}) async {
    return await listSource.updateProfile(fullName: fullName, email: email);
  }
}
