import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_barber_booking_app/components/bottom_nav_bar.dart';
import 'package:flutter_barber_booking_app/components/loading.dart';
import 'package:flutter_barber_booking_app/firebase_options.dart';
import 'package:flutter_barber_booking_app/pages/auth_middleware/auth_middleware_page.dart';
import 'package:flutter_barber_booking_app/pages/features/auth/bloc/auth_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  // firebase setup
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

    class MyApp extends StatelessWidget {
      const MyApp({super.key});

      @override
      Widget build(BuildContext context) {
        AuthBloc authBloc = AuthBloc();

        return BlocProvider(
          // checking user is authenticated or not
          create: (context) => AuthBloc()..add(CheckUserAuthenticatedOrNot()),
          
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: BlocConsumer<AuthBloc, AuthState>(
            // bloc: authBloc,
            builder: (context, state) {
              print(state);
              // Unauthenticated -> auth page (login/register)
              if (state is Unauthenticated || state is AuthInitial) {
                return const AuthMiddlewarePage();
              }

            // authenticated -> home page
            if (state is Authenticated) {
              return const BottonNavBar();
            }
            // looading...
            if (state is AuthLoadingState) {
              return const Loading();
            } else {
              return const Loading();
            }
          },
          listener: (context, state) {
            if (state is AuthErrors) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
        ),
      ),
    );
  }
}
