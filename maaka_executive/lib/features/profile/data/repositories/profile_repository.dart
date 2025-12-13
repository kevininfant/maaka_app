import '../datasources/mock_profile_datasource.dart';
import '../models/profile_data_model.dart';

class ProfileRepository {
  final MockProfileDatasource datasource;

  ProfileRepository(this.datasource);

  Future<ProfileDataModel> getProfile() async {
    return await datasource.getProfile();
  }
}
