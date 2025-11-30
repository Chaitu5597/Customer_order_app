import 'package:customers_order_app/newscreen.dart';
import 'package:customers_order_app/services/auth_gate.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  //supabase setup

  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: "https://loigqbaanawfaxesicsb.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImxvaWdxYmFhbmF3ZmF4ZXNpY3NiIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjQ0OTMyMDAsImV4cCI6MjA4MDA2OTIwMH0.F2yFbwJsTBKcj762hpB6TTwnW0a2bVoJTlY9qqd0e8U",
  );

  // runApp(DevicePreview(builder: (context) => const MyApp()));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(theme: ThemeData(), home: AuthGate());
  }
}
