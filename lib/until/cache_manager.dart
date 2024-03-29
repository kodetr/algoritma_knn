import 'package:get_storage/get_storage.dart';

class CacheManager {
  static void saveDataTitle(String data) {
    final box = GetStorage();
    box.write(CacheManagerKey.DATATITLE.toString(), data);
  }

  static String? loadDataTitle() {
    final box = GetStorage();
    return box.read(CacheManagerKey.DATATITLE.toString());
  }

  static void saveDataDesc(String data) {
    final box = GetStorage();
    box.write(CacheManagerKey.DATADESC.toString(), data);
  }

  static String? loadDataDesc() {
    final box = GetStorage();
    return box.read(CacheManagerKey.DATADESC.toString());
  }

  static void saveDataVariabel(List list) {
    final box = GetStorage();
    box.write(CacheManagerKey.DATAVARIABEL.toString(), list);
  }

  static List? loadDataVariabel() {
    final box = GetStorage();
    return box
        .read<List>(CacheManagerKey.DATAVARIABEL.toString())
        ?.cast<String>();
  }

  static void saveDataClass(List<dynamic> list) {
    final box = GetStorage();
    box.write(CacheManagerKey.DATACLASS.toString(), list);
  }

  static List<dynamic>? loadDataClass() {
    final box = GetStorage();
    return box.read<List<dynamic>>(CacheManagerKey.DATACLASS.toString());
  }

  static void saveKNNJUMLAHK(String data) {
    final box = GetStorage();
    box.write(CacheManagerKey.KNNJUMLAHK.toString(), data);
  }

  static String? loadDataKNNJUMLAHK() {
    final box = GetStorage();
    return box.read(CacheManagerKey.KNNJUMLAHK.toString() ?? '3');
  }

  static void saveKomposisi(String data) {
    final box = GetStorage();
    box.write(CacheManagerKey.KOMPOSISI.toString(), data);
  }

  static String? loadDataKomposisi() {
    final box = GetStorage();
    return box.read(CacheManagerKey.KOMPOSISI.toString());
  }

  static Future<void> removeVariable() async {
    final box = GetStorage();
    await box.remove(CacheManagerKey.DATAVARIABEL.toString());
  }

  static Future<void> removeClass() async {
    final box = GetStorage();
    await box.remove(CacheManagerKey.DATACLASS.toString());
  }
}

enum CacheManagerKey {
  DATAVARIABEL,
  DATACLASS,
  DATATITLE,
  DATADESC,
  KNNJUMLAHK,
  KOMPOSISI
}
