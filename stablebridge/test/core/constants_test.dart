import 'package:flutter_test/flutter_test.dart';
import 'package:stablebridge/core/constants.dart';

void main() {
  group('SBConstants', () {
    test('USDC contract address is correct', () {
      expect(
        SBConstants.usdcContract,
        '0x3c499c542cEF5E3811e1192ce70d8cC03d5c3359',
      );
    });

    test('Polygon chain ID is 137', () {
      expect(SBConstants.polygonChainId, 137);
    });

    test('USDC decimals is 6', () {
      expect(SBConstants.usdcDecimals, 6);
    });

    test('BIP-44 derivation path is correct', () {
      expect(SBConstants.bip44DerivationPath, "m/44'/60'/0'/0/0");
    });
  });
}
