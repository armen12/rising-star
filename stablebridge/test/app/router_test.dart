import 'package:flutter_test/flutter_test.dart';
import 'package:stablebridge/app/router.dart';

void main() {
  group('AppRoutes', () {
    test('welcome route is root', () {
      expect(AppRoutes.welcome, '/');
    });

    test('all routes are defined', () {
      expect(AppRoutes.home, '/home');
      expect(AppRoutes.send, '/send');
      expect(AppRoutes.sendConfirm, '/send/confirm');
      expect(AppRoutes.receive, '/receive');
      expect(AppRoutes.topup, '/topup');
      expect(AppRoutes.contacts, '/contacts');
      expect(AppRoutes.settings, '/settings');
      expect(AppRoutes.transactionDetail, '/transaction/:txHash');
    });

    test('onboarding routes are defined', () {
      expect(AppRoutes.createWallet, '/create-wallet');
      expect(AppRoutes.backupSeed, '/backup-seed');
      expect(AppRoutes.importWallet, '/import-wallet');
    });
  });
}
