import '../datasources/mock_wallet_datasource.dart';
import '../models/earnings_data_model.dart';

abstract class WalletRepository {
  Future<EarningsDataModel> getEarnings();
}

class WalletRepositoryImpl implements WalletRepository {
  final MockWalletDatasource datasource;

  WalletRepositoryImpl(this.datasource);

  @override
  Future<EarningsDataModel> getEarnings() async {
    return await datasource.getEarningsData();
  }
}
