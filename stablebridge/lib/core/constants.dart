abstract final class SBConstants {
  // Polygon Mainnet
  static const polygonChainId = 137;
  static const usdcContract = '0x3c499c542cEF5E3811e1192ce70d8cC03d5c3359';
  static const usdcDecimals = 6;

  // RPC URLs (overridden by .env in production)
  static const alchemyRpcUrl = String.fromEnvironment(
    'ALCHEMY_RPC_URL',
    defaultValue: 'https://polygon-mainnet.g.alchemy.com/v2/DEMO_KEY',
  );

  static const backendUrl = String.fromEnvironment(
    'BACKEND_URL',
    defaultValue: 'http://localhost:8080',
  );

  // BIP-44 derivation path for Ethereum/Polygon
  static const bip44DerivationPath = "m/44'/60'/0'/0/0";

  // Block confirmation depth
  static const safeBlockDepth = 128;

  // EIP Standards
  static const eip681Prefix = 'polygon';

  // API paths
  static const apiVersion = '/api/v1';
}
