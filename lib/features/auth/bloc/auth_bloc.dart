import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../data/auth_repository.dart';

part 'auth_event.dart';

part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repo;
  Timer? _timer;

  AuthBloc(this.repo) : super(AuthInitial()) {
    on<PhoneChangedEvent>((event, emit) {
      final isComplete = event.phone.replaceAll(RegExp(r'\D'), '').length == 12;
      emit(OtpReady(isPhoneComplete: isComplete));
    });
    on<InitAuth>((event, emit) async {
      emit(AuthLoading());
      await repo.initAnonymous();
      emit(AuthReady());
    });
    on<RequestOtpEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        final success = await repo.requestOtp(event.phone);
        if (success) {
          emit(OtpSent(secondsLeft: 30));
          _startTimer();
        } else {
          emit(AuthError("OTP yuborilmadi. Iltimos, keyinroq urinib ko‘ring."));
        }
      } catch (e) {
        if (e.toString().contains("rate-limit")) {
          emit(
            AuthError(
              "Siz juda ko‘p so‘rov yubordingiz. Iltimos, bir necha daqiqadan keyin urinib ko‘ring.",
            ),
          );
        } else {
          emit(AuthError(e.toString()));
        }
      }
    });

    on<AuthCancelOtpEvent>((event, emit) {
      _timer?.cancel();
    });
    on<LoginOrSignupEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        final auth = await repo.loginOrSignup(
          phone: event.phone,
          pinCode: event.pinCode,
        );

        emit(Authenticated(token: auth.token, refreshToken: auth.refreshToken));
      } catch (e) {
        if (e.toString().contains("INVALID_PIN")) {
          emit(AuthError("PIN kod noto‘g‘ri."));
        } else {
          emit(AuthError("Login amalga oshmadi."));
        }
      }
    });

    on<OtpTickEvent>((event, emit) {
      emit(OtpSent(secondsLeft: event.secondsLeft));
    });

    on<OtpExpiredEvent>((event, emit) {
      _timer?.cancel();
      emit(AuthReady());
    });
  }

  // OTP so‘rash

  void _startTimer() {
    int seconds = 30;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      seconds--;
      if (seconds > 0) {
        add(OtpTickEvent(seconds));
      } else {
        add(OtpExpiredEvent());
      }
    });
  }

  void cancelTimer() {
    _timer?.cancel();
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
