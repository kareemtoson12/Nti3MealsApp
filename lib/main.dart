import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_10/core/firebase/firebase_db.dart';
import 'package:project_10/features/auth/cubit/logic.dart';
import 'package:project_10/features/home/cubit/logic.dart';
import 'package:project_10/features/splash/pages/splash_screen.dart';
import 'package:project_10/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: MultiBlocProvider(
        providers: [
          //auth cubit
          BlocProvider(
            create: (context) => AuthCubit(firebaseDB: FirebaseDB()),
          ),

          //home cubit
          BlocProvider(
            create: (context) => HomeCubit(firebaseDb: FirebaseDB()),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: SplashScreen(),
        ),
      ),
    );
  }
}
