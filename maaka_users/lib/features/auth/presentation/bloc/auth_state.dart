import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable {
  const AuthState();
  @override
  List<Object> get props => [];
}

class AuthInitial extends AuthState {}
class AuthLoading extends AuthState {}
class OtpSentSuccess extends AuthState {}
class AuthVerifiedSuccess extends AuthState {} // OTP Verified
class MpinCreatedSuccess extends AuthState {}
class ProfileUpdateSuccess extends AuthState {}
class AuthAuthenticated extends AuthState {} // Fully logged in
class AuthError extends AuthState {
  final String message;
  const AuthError(this.message);
}
