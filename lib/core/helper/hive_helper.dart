import 'package:hive_flutter/adapters.dart';

class HiveHelper<T> {
  final String boxName;
  Box<T>? _box;

  HiveHelper(this.boxName);

  Future<void> openBox() async {
    if (!(_box?.isOpen ?? false)) {
      _box = await Hive.openBox<T>(boxName);
    }
  }

  Box<T> get box {
    if (_box == null) {
      throw Exception("Box not opened. Call openBox() first.");
    }
    return _box!;
  }

  Future<void> put(String key, T value) async {
    await box.put(key, value);
  }

  Future<T?> get(String key) async {
    return await box.get(key);
  }

  Future<void> delete(String key) async {
    await box.delete(key);
  }

  Future<void> clear() async {
    await box.clear();
  }

  Future<void> close() async {
    await _box?.close();
    _box = null;
  }
}
