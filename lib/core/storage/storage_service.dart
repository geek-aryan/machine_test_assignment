import 'package:get_storage/get_storage.dart';

class StorageService {
  static final box = GetStorage();

  static Future init() async {
    await GetStorage.init();
  }

  static String? get token => box.read("token");

  static saveToken(String token) {
    box.write("token", token);
  }

  static logout() {
    box.erase();
  }
}
