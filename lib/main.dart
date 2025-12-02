import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'view_model/dashboard_view_model.dart';
import 'app.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => DashboardViewModel(),
      child: const MyApp(),
    ),
  );
}
