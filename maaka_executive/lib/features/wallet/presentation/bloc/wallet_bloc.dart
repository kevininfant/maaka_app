import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/wallet_repository_impl.dart';
import 'wallet_event.dart';
import 'wallet_state.dart';

export 'wallet_event.dart';
export 'wallet_state.dart';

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
