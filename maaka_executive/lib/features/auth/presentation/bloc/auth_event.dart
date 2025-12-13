import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object> get props => [];
}

class LoginRequested extends AuthEvent {
  final String mobile;
  final String password;

  const LoginRequested({required this.mobile, required this.password});

  @override
  List<Object> get props => [mobile, password];
}
class RegisterRequested extends AuthEvent {
  final String name;
  final String email;
  final String mobile;
  final String password;
  final String vehicleType;
  final String address;
  final String city;
  final String state;
  final String zip;

  const RegisterRequested({
    required this.name,
    required this.email,
    required this.mobile,
    required this.password,
    required this.vehicleType,
    required this.address,
    required this.city,
    required this.state,
    required this.zip,
  });

  @override
  List<Object> get props => [name, email, mobile, password, vehicleType, address, city, state, zip];
}
