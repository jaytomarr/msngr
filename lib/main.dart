import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:msngr/common/routes/routes.dart';
import 'package:msngr/common/theme/dark_theme.dart';
import 'package:msngr/common/theme/light_theme.dart';
import 'package:msngr/feature/auth/controller/auth_controller.dart';
import 'package:msngr/feature/home/pages/home_page.dart';
import 'package:msngr/feature/welcome/pages/welcome_page.dart';
import 'package:msngr/firebase_options.dart';

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MSNGR',
      theme: lightTheme(),
      darkTheme: darkTheme(),
      themeMode: ThemeMode.system,
      home: ref
          .watch(userInfoAuthProvider)
          .when(
            data: (user) {
              FlutterNativeSplash.remove();
              if (user == null) return WelcomePage();
              return HomePage();
            },
            error: (error, trace) {
              return Scaffold(
                body: Center(child: Text('Something went wrong!')),
              );
            },
            loading: () {
              return SizedBox();
            },
          ),
      onGenerateRoute: Routes.onGenerateRoute,
    );
  }
}
