import '../datasources/mock_dashboard_datasource.dart';
import '../models/dashboard_data_model.dart';

class DashboardRepository {
  final MockDashboardDatasource datasource;

  DashboardRepository(this.datasource);

  Future<DashboardDataModel> fetchDashboardData() async {
    return await datasource.getDashboardData();
  }
}
