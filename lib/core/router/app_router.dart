import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: '/menu',
  routes: [
    GoRoute(
      path: '/menu',
      builder: (context, state) =>
          Scaffold(body: Center(child: Text("منو میز ${state.uri.queryParameters['table'] ?? "-"}"))),
    ),
    GoRoute(
      path: '/admin',
      builder: (context, state) => Scaffold(body: Center(child: Text("مدیریت"))),
    ),
  ],
);
