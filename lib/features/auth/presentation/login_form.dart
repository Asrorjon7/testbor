import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../widget/custom_textfield.dart';
import '../../widget/loading_widget.dart' hide CustomTextField;
import '../../widget/utils.dart';
import '../bloc/auth_bloc.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final phoneController = TextEditingController();
    final codeController = TextEditingController();
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is Authenticated) {
          context.read<AuthBloc>().cancelTimer();
          context.go("/home");
        }

        if (state is AuthError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;
        bool isPhoneComplete = state is OtpReady && state.isPhoneComplete;
        bool otpSent = state is OtpSent;

        return LoadingOverlay(
          isLoading: isLoading,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Xush kelibsiz",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.normal,
                    color: Color(0xFF2575FC),
                  ),
                ),
                const SizedBox(height: 20),
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    bool otpSent = state is OtpSent;
                    int secondsLeft = otpSent ? state.secondsLeft : 0;

                    return Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            keyboardType: TextInputType.number,
                            controller: phoneController,
                            label: "Telefon raqam",
                            enabled: !otpSent,
                            icon: Icons.phone,
                            maskFormatter: phoneMask,
                            onChanged: (value) {
                              context.read<AuthBloc>().add(PhoneChangedEvent(value));
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        otpSent
                            ? Text(
                                "${secondsLeft ~/ 60}:${(secondsLeft % 60).toString().padLeft(2, '0')}",
                              )
                            : const SizedBox(width: 8),
                        if (isPhoneComplete)
                          IconButton(
                            icon: const Icon(Icons.arrow_forward),
                            onPressed: () {
                              final phone = phoneController.text.trim();
                              if (phone.isNotEmpty) {
                                context.read<AuthBloc>().add(
                                  RequestOtpEvent(phone),
                                );
                              }
                            },
                          ),
                       // if (!isPhoneComplete || otpSent)
                        //  const SizedBox(width: 48),
                      ],
                    );

                  },
                ),

                const SizedBox(height: 16),
                if (otpSent) ...[
                  CustomTextField(
                    controller: codeController,
                    label: "SMS kod",
                    icon: Icons.lock,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: isLoading
                          ? null
                          : () {
                        context.read<AuthBloc>().add(LoginOrSignupEvent(
                            phone: phoneController.text,
                            pinCode: codeController.text));
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        backgroundColor: const Color(0xFF2575FC),
                      ),
                      child: const Text(
                        "Login",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.normal,
                          color: Colors.white
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
