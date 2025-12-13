import 'dart:async';
import '../models/user_model.dart';

abstract class MockAuthDatasource {
  Future<UserModel> login(String mobile, String password);
  Future<UserModel> register({
    required String name,
    required String email,
    required String mobile,
    required String password,
    required String vehicleType,
    required String address,
    required String city,
    required String state,
    required String zip,
  });
}

class MockAuthDatasourceImpl implements MockAuthDatasource {
  @override
  Future<UserModel> login(String mobile, String password) async {
    // Simulate Network Delay like a Service Call
    await Future.delayed(const Duration(seconds: 2));

    if (mobile.isNotEmpty && password.length >= 4) {
      return UserModel(
        id: 'user_001',
        name: 'Arjun Kumar',
        email: 'arjun.kumar@maaka.com',
        role: 'Executive',
      );
    } else {
      throw Exception('Invalid Credentials');
    }
  }

  @override
  Future<UserModel> register({
    required String name,
    required String email,
    required String mobile,
    required String password,
    required String vehicleType,
    required String address,
    required String city,
    required String state,
    required String zip,
  }) async {
    await Future.delayed(const Duration(seconds: 2));
    // Simulate successful registration
    return UserModel(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      email: email,
      role: 'Executive',
    );
  }
}
