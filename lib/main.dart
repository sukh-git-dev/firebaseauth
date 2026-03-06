import 'package:task/screens/auth_screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/core/auth_repo.dart';
import 'package:task/cubits/get_profile_cubit.dart';
import 'package:task/cubits/login_cubit.dart';
import 'package:task/cubits/otp_cubit.dart';
import 'package:task/cubits/register_cubit.dart';
import 'package:task/cubits/update_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => AuthRepository(),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => RegisterCubit(context.read<AuthRepository>()),
          ),
          BlocProvider(
            create: (context) => LoginCubit(context.read<AuthRepository>()),
          ),
          BlocProvider(
            create: (context) => OtpCubit(context.read<AuthRepository>()),
          ),
          BlocProvider(
            create: (context) => GetProfileCubit(context.read<AuthRepository>()),
          ),
          BlocProvider(
            create: (context) => UpdateCubit(context.read<AuthRepository>()),
          ),
        ],
        child: MaterialApp(
          title: 'Fire Base Auth',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          home: LoginScreen(),
        ),
      ),
    );
  }
}
