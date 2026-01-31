import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'providers/fortune_provider.dart';

void main() {
  runApp(const MistikAuraApp());
}

class MistikAuraApp extends StatelessWidget {
  const MistikAuraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FortuneProvider()),
      ],
      child: MaterialApp.router(
        title: 'Mistik Aura Fal Yorumcusu',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
