import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/users/data/datasource/users_repository.dart';
import 'features/users/presentation/bloc/users_bloc.dart';
import 'features/users/presentation/screens/user_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase Initialization
  try {
    await Firebase.initializeApp(
      // options: FirebaseOptions(apiKey: apiKey, appId: appId, messagingSenderId: messagingSenderId, projectId: projectId)
    );
  } catch (_) {
    // For manual Firebase setup (no FlutterFire CLI)
    await Firebase.initializeApp();
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (_) => UsersBloc(UsersRepository())..add(const UsersEvent.subscribeUsers()))],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Firestore Real-Time Demo',
        theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue)),
        home: const UsersPage(),
      ),
    );
  }
}
