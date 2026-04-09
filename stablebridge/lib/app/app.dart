import 'package:flutter/material.dart';

import 'package:stablebridge/app/router.dart';
import 'package:stablebridge/app/theme.dart';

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
