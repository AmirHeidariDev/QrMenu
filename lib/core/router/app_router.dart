import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:qrmenu/features/menu/presentation/menu_page.dart';

final appRouter = GoRouter(
  initialLocation: '/menu',
  routes: [
    GoRoute(
      path: '/menu',
      builder: (context, state) => MenuPage(table: state.uri.queryParameters['table']),
    ),
    GoRoute(
      path: '/admin',
      builder: (context, state) => Scaffold(body: Center(child: Text("مدیریت"))),
    ),
  ],
);
