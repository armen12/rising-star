import 'package:flutter/material.dart';

import 'package:stablebridge/app/app.dart';
import 'package:stablebridge/core/di/injection.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  runApp(const StableBridgeApp());
}
