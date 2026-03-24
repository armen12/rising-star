import 'package:flutter/material.dart';

import 'router.dart';
import 'theme.dart';

class StableBridgeApp extends StatelessWidget {
  const StableBridgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'StableBridge',
      theme: SBTheme.light,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
