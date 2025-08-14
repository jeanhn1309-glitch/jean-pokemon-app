import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:talker/talker.dart';

import 'app/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Performance optimizations for low-end devices
  if (const bool.fromEnvironment('dart.vm.product')) {
    // Disable debug features in production
    debugPrint = (String? message, {int? wrapWidth}) {};
  }
  
  // Initialize environment variables
  try {
    await dotenv.load(fileName: '.env');
  } catch (e) {
    // .env file might not exist, use default values
    Talker().warning('Could not load .env file: $e');
  }
  
  runApp(
    const ProviderScope(
      child: PokedexApp(),
    ),
  );
}
 