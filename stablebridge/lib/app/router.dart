import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:stablebridge/features/contacts/presentation/screens/contacts_screen.dart';
import 'package:stablebridge/features/onboarding/presentation/screens/backup_seed_screen.dart';
import 'package:stablebridge/features/onboarding/presentation/screens/create_wallet_screen.dart';
import 'package:stablebridge/features/onboarding/presentation/screens/import_wallet_screen.dart';
import 'package:stablebridge/features/onboarding/presentation/screens/welcome_screen.dart';
import 'package:stablebridge/features/topup/presentation/screens/topup_screen.dart';
import 'package:stablebridge/features/transfer/presentation/screens/receive_screen.dart';
import 'package:stablebridge/features/transfer/presentation/screens/send_confirm_screen.dart';
import 'package:stablebridge/features/transfer/presentation/screens/send_screen.dart';
import 'package:stablebridge/features/transfer/presentation/screens/transaction_detail_screen.dart';
import 'package:stablebridge/features/wallet/presentation/screens/home_screen.dart';
import 'package:stablebridge/features/wallet/presentation/screens/settings_screen.dart';

abstract final class AppRoutes {
  static const welcome = '/';
  static const createWallet = '/create-wallet';
  static const backupSeed = '/backup-seed';
  static const importWallet = '/import-wallet';
  static const home = '/home';
  static const send = '/send';
  static const sendConfirm = '/send/confirm';
  static const receive = '/receive';
  static const topup = '/topup';
  static const contacts = '/contacts';
  static const transactionDetail = '/transaction/:txHash';
  static const settings = '/settings';
}

final router = GoRouter(
  initialLocation: AppRoutes.welcome,
  routes: [
    GoRoute(
      path: AppRoutes.welcome,
      builder: (context, state) => const WelcomeScreen(),
    ),
    GoRoute(
      path: AppRoutes.createWallet,
      builder: (context, state) => const CreateWalletScreen(),
    ),
    GoRoute(
      path: AppRoutes.backupSeed,
      builder: (context, state) => const BackupSeedScreen(),
    ),
    GoRoute(
      path: AppRoutes.importWallet,
      builder: (context, state) => const ImportWalletScreen(),
    ),
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: AppRoutes.send,
      builder: (context, state) => const SendScreen(),
    ),
    GoRoute(
      path: AppRoutes.sendConfirm,
      builder: (context, state) => const SendConfirmScreen(),
    ),
    GoRoute(
      path: AppRoutes.receive,
      builder: (context, state) => const ReceiveScreen(),
    ),
    GoRoute(
      path: AppRoutes.topup,
      builder: (context, state) => const TopupScreen(),
    ),
    GoRoute(
      path: AppRoutes.contacts,
      builder: (context, state) => const ContactsScreen(),
    ),
    GoRoute(
      path: AppRoutes.transactionDetail,
      builder: (context, state) {
        final txHash = state.pathParameters['txHash'] ?? '';
        return TransactionDetailScreen(txHash: txHash);
      },
    ),
    GoRoute(
      path: AppRoutes.settings,
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Text('Page not found: ${state.uri}'),
    ),
  ),
);
