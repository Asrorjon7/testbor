part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class OtpTickEvent extends AuthEvent {
  final int secondsLeft;

  OtpTickEvent(this.secondsLeft);

  @override
  List<Object?> get props => [secondsLeft];
}

class OtpExpiredEvent extends AuthEvent {}

class AuthCancelOtpEvent extends AuthEvent {}

class InitAuth extends AuthEvent {}

class PhoneChangedEvent extends AuthEvent {
  final String phone;

  PhoneChangedEvent(this.phone);

  @override
  List<Object?> get props => [phone];
}

class RequestOtpEvent extends AuthEvent {
  final String phone;

  RequestOtpEvent(this.phone);

  @override
  List<Object?> get props => [phone];
}

class LoginOrSignupEvent extends AuthEvent {
  final String phone;
  final String pinCode;

  LoginOrSignupEvent({required this.phone, required this.pinCode});

  @override
  List<Object?> get props => [phone, pinCode];
}
