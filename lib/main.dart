import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_module_4/core/firebase/firebase_db.dart';
import 'package:flutter_module_4/features/auth/cubit/logic.dart';
import 'package:flutter_module_4/features/home/cubit/logic.dart';
import 'package:flutter_module_4/features/splash/pages/splash_screen.dart';
import 'package:flutter_module_4/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        //auth cubit
        BlocProvider(create: (context) => AuthCubit(firebaseDB: FirebaseDB())),

        BlocProvider(create: (context) => MaelCubit(firebaseDB: FirebaseDB())),
      ],
      child: SafeArea(
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: SplashScreen(),
        ),
      ),
    );
  }
}
