import 'dart:async';
import '../models/profile_data_model.dart';

abstract class MockProfileDatasource {
  Future<ProfileDataModel> getProfile();
}

class MockProfileDatasourceImpl implements MockProfileDatasource {
  @override
  Future<ProfileDataModel> getProfile() async {
    await Future.delayed(const Duration(seconds: 1)); // Mock API delay

    return ProfileDataModel(
      name: "Arjun Kumar",
      email: "arjun.kumar@example.com",
      mobile: "+91 98765 43210",
      vehicleType: "Bike",
      vehicleNumber: "TN-01-AB-1234",
      totalDeliveries: 1540,
      rating: 4.8,
      joinedDate: "12 Aug 2024",
    );
  }
}
