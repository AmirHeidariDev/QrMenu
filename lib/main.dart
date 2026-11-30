import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qrmenu/core/router/app_router.dart';
import 'package:qrmenu/core/theme/app_theme.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'منوی رستوران',
      theme: AppTheme.light,
      routerConfig: appRouter,
      locale: Locale('fa'),
      supportedLocales: [Locale('fa')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
    );
  }
}
