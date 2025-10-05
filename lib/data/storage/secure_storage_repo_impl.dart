import 'package:expense_tracker_lite/domain/repositories/storage_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SecureStorageRepoImpl implements StorageRepo {
  SecureStorageRepoImpl({required this.storage, required this.sharedPrefs});

  final FlutterSecureStorage storage;
  final SharedPreferences sharedPrefs;

  @override
  Future<void> delete(String key) async {
    await storage.delete(key: key);
  }

  @override
  Future<void> deleteAll() async {
    await storage.deleteAll();
  }

  @override
  Future<String?> read(String key) async {
    try {
      return await storage.read(key: key);
    } catch (ex) {
      debugPrint(ex.toString());

      return null;
    }
  }

  @override
  Future<void> write({required String key, required String value}) async {
    await storage.write(key: key, value: value);
  }

  @override
  Future<void> clear() async {
    if (sharedPrefs.getBool('first_run') ?? true) {
      await deleteAll();
      await sharedPrefs.clear();
      await sharedPrefs.setBool('first_run', false);
    }
  }
}
