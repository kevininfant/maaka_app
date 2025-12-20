import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object> get props => [];
}

class SendOtpEvent extends AuthEvent {
  final String mobile;
  const SendOtpEvent(this.mobile);
}

class VerifyOtpEvent extends AuthEvent {
  final String mobile;
  final String otp;
  const VerifyOtpEvent(this.mobile, this.otp);
}

class SetMpinEvent extends AuthEvent {
  final String mpin;
  const SetMpinEvent(this.mpin);
}

class LoginWithMpinEvent extends AuthEvent {
  final String mpin;
  const LoginWithMpinEvent(this.mpin);
}

class RegisterRequestedEvent extends AuthEvent {
  final String fullName;
  final String email;
  final String mobile;
  final String password;

  const RegisterRequestedEvent({
    required this.fullName,
    required this.email,
    required this.mobile,
    required this.password,
  });
}

class UpdateProfileRequested extends AuthEvent {
  final String? fullName;
  final String? email;

  const UpdateProfileRequested({this.fullName, this.email});
}
