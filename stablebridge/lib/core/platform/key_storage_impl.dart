import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

import 'package:stablebridge/core/platform/key_storage.dart';

/// KeyStorage implementation using flutter_secure_storage.
///
/// iOS: Keychain with first_unlock_this_device accessibility.
/// Android: EncryptedSharedPreferences backed by KeyStore.
@LazySingleton(as: KeyStorage)
class KeyStorageImpl implements KeyStorage {
  static const _privateKeyKey = 'stablebridge_private_key';

  final FlutterSecureStorage _storage;

  KeyStorageImpl()
      : _storage = const FlutterSecureStorage(
          iOptions: IOSOptions(
            accessibility: KeychainAccessibility.first_unlock_this_device,
          ),
          aOptions: AndroidOptions(encryptedSharedPreferences: true),
        );

  @override
  Future<void> storePrivateKey(String key) async {
    await _storage.write(key: _privateKeyKey, value: key);
  }

  @override
  Future<String?> readPrivateKey() async {
    return _storage.read(key: _privateKeyKey);
  }

  @override
  Future<void> deletePrivateKey() async {
    await _storage.delete(key: _privateKeyKey);
  }

  @override
  Future<bool> hasPrivateKey() async {
    return _storage.containsKey(key: _privateKeyKey);
  }
}
