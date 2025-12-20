import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

export 'auth_event.dart';
export 'auth_state.dart';

// BLoC
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  AuthBloc(this.authRepository) : super(AuthInitial()) {
    on<SendOtpEvent>(_onSendOtp);
    on<VerifyOtpEvent>(_onVerifyOtp);
    on<SetMpinEvent>(_onSetMpin);
    on<LoginWithMpinEvent>(_onLoginWithMpin);
    on<RegisterRequestedEvent>(_onRegisterRequested);
    on<UpdateProfileRequested>(_onUpdateProfileRequested);
  }

  Future<void> _onSendOtp(SendOtpEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await authRepository.sendOtp(event.mobile);
      emit(OtpSentSuccess());
    } catch (e) {
      emit(const AuthError("Failed to send OTP"));
    }
  }

  Future<void> _onVerifyOtp(VerifyOtpEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final isValid = await authRepository.verifyOtp(event.mobile, event.otp);
      if (isValid) {
        emit(AuthVerifiedSuccess());
      } else {
        emit(const AuthError("Invalid OTP"));
      }
    } catch (e) {
      emit(const AuthError("Verification Failed"));
    }
  }

  Future<void> _onSetMpin(SetMpinEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await authRepository.setMpin(event.mpin);
      emit(MpinCreatedSuccess());
    } catch (e) {
      emit(const AuthError("Failed to create MPIN"));
    }
  }

    Future<void> _onLoginWithMpin(LoginWithMpinEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final isValid = await authRepository.loginMpin(event.mpin);
       if (isValid) {
        emit(AuthAuthenticated());
      } else {
        emit(const AuthError("Invalid MPIN"));
      }
    } catch (e) {
      emit(const AuthError("Failed to login"));
    }
  }

  Future<void> _onRegisterRequested(RegisterRequestedEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final success = await authRepository.register(
        fullName: event.fullName,
        email: event.email,
        mobile: event.mobile,
        password: event.password,
      );
      if (success) {
        emit(AuthAuthenticated()); // Or a specific Registered state if needed, but logging in is standard
      } else {
        emit(const AuthError("Registration failed"));
      }
    } catch (e) {
      emit(const AuthError("Registration Error"));
    }
  }

  Future<void> _onUpdateProfileRequested(UpdateProfileRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final success = await authRepository.updateProfile(
        fullName: event.fullName,
        email: event.email,
      );
      if (success) {
        emit(ProfileUpdateSuccess());
      } else {
        emit(const AuthError("Profile Update failed"));
      }
    } catch (e) {
      emit(const AuthError("Profile Update Error"));
    }
  }
}
