import 'package:hive/hive.dart';

class LocalStorage {
  static late Box _box;
  static const email = 'email';
  static const password= 'password';

  static init() {
    _box = Hive.box('user');
  }

  static cachData(String key, String? value) {
    _box.put(key, value);
  }

  static getData(String key) {
    return _box.get(key);
  }
}
