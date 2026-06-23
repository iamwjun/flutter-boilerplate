import 'package:boilerplate/core/auth/auth_controller.dart';
import 'package:boilerplate/features/auth/presentation/login_page.dart';
import 'package:boilerplate/features/home/presentation/home_shell.dart';
import 'package:flutter/material.dart';

class BoilerplateApp extends StatefulWidget {
  const BoilerplateApp({super.key, AuthController? authController})
    : _authController = authController;

  final AuthController? _authController;

  @override
  State<BoilerplateApp> createState() => _BoilerplateAppState();
}

class _BoilerplateAppState extends State<BoilerplateApp> {
  late final AuthController _authController =
      widget._authController ?? AuthController();

  @override
  void dispose() {
    if (widget._authController == null) {
      _authController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Boilerplate',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: AnimatedBuilder(
        animation: _authController,
        builder: (context, _) {
          if (_authController.isAuthenticated) {
            return HomeShell(authController: _authController);
          }

          return LoginPage(authController: _authController);
        },
      ),
    );
  }
}
