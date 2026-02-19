import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_bor_app/features/profile/data/profile_repository.dart';
import 'package:test_bor_app/features/profile/data/profile_service.dart';
import 'core/router/app_router.dart';
import 'features/auth/bloc/auth_bloc.dart';
import 'features/auth/data/aut_service.dart';
import 'features/auth/data/auth_repository.dart';
import 'features/profile/bloc/profile_bloc.dart';

void main() {
  final repo = AuthRepository(AuthService());
  final profile = ProfileRepository(ProfileService());

  runApp(MyApp(repo, profile));
}

class MyApp extends StatelessWidget {
  final AuthRepository repo;
  final ProfileRepository profileRepository;

  const MyApp(this.repo, this.profileRepository, {super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthBloc(repo)..add(InitAuth())),
        BlocProvider(
          create: (_) =>
              ProfileBloc(profileRepository)..add(LoadProfileEvent()),
        ),
      ],
      child: MaterialApp.router(
        routerConfig: AppRouter.router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
