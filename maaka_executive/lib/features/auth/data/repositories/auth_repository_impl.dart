import '../datasources/mock_auth_datasource.dart';
import '../models/user_model.dart';

class AuthRepository {
  final MockAuthDatasource datasource;

  AuthRepository(this.datasource);

  Future<UserModel> login(String mobile, String password) async {
    return await datasource.login(mobile, password);
  }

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
    return await datasource.register(
      name: name,
      email: email,
      mobile: mobile,
      password: password,
      vehicleType: vehicleType,
      address: address,
      city: city,
      state: state,
      zip: zip,
    );
  }
}
