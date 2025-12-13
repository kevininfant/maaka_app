import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/earnings_data_model.dart';
import '../../data/repositories/wallet_repository_impl.dart';

// Events
abstract class WalletEvent extends Equatable {
  const WalletEvent();
  @override
  List<Object> get props => [];
}

class LoadEarnings extends WalletEvent {}

// States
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

// Bloc
class WalletBloc extends Bloc<WalletEvent, WalletState> {
  final WalletRepository repository;

  WalletBloc({required this.repository}) : super(WalletInitial()) {
    on<LoadEarnings>(_onLoadEarnings);
  }

  Future<void> _onLoadEarnings(LoadEarnings event, Emitter<WalletState> emit) async {
    emit(WalletLoading());
    try {
      final earnings = await repository.getEarnings();
      emit(WalletLoaded(earnings));
    } catch (e) {
      emit(WalletError(e.toString()));
    }
  }
}
