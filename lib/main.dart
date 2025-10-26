import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';
import 'bloc/collection_bloc.dart';
import 'repositories/collection_repository.dart';
import 'pages/collection_page.dart';
import 'pages/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<CollectionRepository>(
          create: (context) => CollectionRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<CollectionBloc>(
            create: (context) => CollectionBloc(
              repository: context.read<CollectionRepository>(),
            ),
          ),
        ],
        child: MaterialApp(
          title: 'One Cask',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: false,
            scaffoldBackgroundColor: const Color(0xFF0B1519),
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF00D4AA),
              secondary: Color(0xFF2A2F3E),
              surface: Color(0xFF2A2F3E),
            ),
          ),
          home: const SplashScreen(),
        ),
      ),
    );
  }
}
