/// Abstract interface for secure key storage.
///
/// Platform implementations use iOS Keychain / Android Keystore
/// via flutter_secure_storage under the hood.
abstract interface class KeyStorage {
  Future<void> storePrivateKey(String key);
  Future<String?> readPrivateKey();
  Future<void> deletePrivateKey();
  Future<bool> hasPrivateKey();
}
