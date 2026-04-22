import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'theme/app_theme.dart';
import 'screens/landing_page.dart';

void main() {
  runApp(const MyApp());
}

final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const LandingPage(),
    ),
    // Placeholder routes for login and register
    GoRoute(
      path: '/login',
      builder: (context, state) => Scaffold(
        appBar: AppBar(title: const Text('Login')),
        body: const Center(child: Text('Login Page Placeholder')),
      ),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => Scaffold(
        appBar: AppBar(title: const Text('Register')),
        body: const Center(child: Text('Register Page Placeholder')),
      ),
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Apúntatelo',
      theme: AppTheme.darkTheme,
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
    );
  }
}
