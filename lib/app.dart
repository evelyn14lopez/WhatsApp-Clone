import 'package:flutter/material.dart';
import 'core/constants/app_colors.dart';
import 'core/constants/app_text.dart';
import 'ui/views/dashboard_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppText.appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.backgroundColor,
        appBarTheme:
            const AppBarTheme(backgroundColor: AppColors.appBarColor),
      ),
      home: const DashboardView(),
    );
  }
}
