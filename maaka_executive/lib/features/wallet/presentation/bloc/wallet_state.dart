import 'package:equatable/equatable.dart';
import '../../data/models/earnings_data_model.dart';

abstract class WalletState extends Equatable {
  const WalletState();
  @override
  List<Object> get props => [];
}

class WalletInitial extends WalletState {}
class WalletLoading extends WalletState {}
class WalletLoaded extends WalletState {
  final EarningsDataModel earnings;
  const WalletLoaded(this.earnings);
  @override
  List<Object> get props => [earnings];
}
class WalletError extends WalletState {
  final String message;
  const WalletError(this.message);
  @override
  List<Object> get props => [message];
}
