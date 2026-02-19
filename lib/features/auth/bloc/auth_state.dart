part of 'auth_bloc.dart';

abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthReady extends AuthState {}

class OtpSent extends AuthState {
  final int secondsLeft;

  OtpSent({required this.secondsLeft});

  @override
  List<Object?> get props => [secondsLeft];
}
class Authenticated extends AuthState {
  final String token;
  final String refreshToken;

   Authenticated({
    required this.token,
    required this.refreshToken,
  });

  @override
  List<Object?> get props => [token, refreshToken];
}
class OtpReady extends AuthState {
  final bool isPhoneComplete;
   OtpReady({this.isPhoneComplete = false});

  @override
  List<Object?> get props => [isPhoneComplete];
}

class AuthError extends AuthState {
  final String message;

  AuthError(this.message);

  @override
  List<Object?> get props => [message];
}
