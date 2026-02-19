import 'package:flutter/material.dart';
import 'core/storage/secure_storage.dart';
import 'package:go_router/go_router.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    check();
  }

  void check() async {
    final isAuth = await SecureStorage.isAuthenticated();
    await Future.delayed(const Duration(seconds: 2));

    if (isAuth) {
      context.go("/home");
    } else {
      context.go("/login");
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
