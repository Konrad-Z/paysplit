import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/login_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://wgbfmsqrsddnnnzfcoxw.supabase.co',
    anonKey: 'sb_publishable_KOTE6b-e2Wk3iSRZ4V6mmw_f9aOYofy',
  );
  runApp(PaySplitApp());
}

class PaySplitApp extends StatelessWidget {
  const PaySplitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PaySplit',
      theme: AppTheme.light,
      home: const LoginScreen(),
    );
  }
}