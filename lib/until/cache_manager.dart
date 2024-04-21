import 'dart:convert';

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

  static void saveDataAtribut(List list) {
    final box = GetStorage();
    box.write(CacheManagerKey.DATAATRIBUT.toString(), list);
  }

  static List? loadDataAtribut() {
    final box = GetStorage();
    return box
        .read<List>(CacheManagerKey.DATAATRIBUT.toString())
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
    return box.read(CacheManagerKey.KNNJUMLAHK.toString());
  }

  static void saveKomposisi(String data) {
    final box = GetStorage();
    box.write(CacheManagerKey.KOMPOSISI.toString(), data);
  }

  static String? loadDataSupport() {
    final box = GetStorage();
    return box.read(CacheManagerKey.SUPPORT.toString());
  }

  static void saveSupport(String data) {
    final box = GetStorage();
    box.write(CacheManagerKey.SUPPORT.toString(), data);
  }

  static String? loadDataConfidenct() {
    final box = GetStorage();
    return box.read(CacheManagerKey.CONFIDANCT.toString());
  }

  static void saveConfidenct(String data) {
    final box = GetStorage();
    box.write(CacheManagerKey.CONFIDANCT.toString(), data);
  }

  static String? loadDataConfidenctTerbaik() {
    final box = GetStorage();
    return box.read(CacheManagerKey.CONFIDANCTTERBAIK.toString());
  }

  static void saveConfidenctTerbaik(String data) {
    final box = GetStorage();
    box.write(CacheManagerKey.CONFIDANCTTERBAIK.toString(), data);
  }

  static String? loadDataKomposisi() {
    final box = GetStorage();
    return box.read(CacheManagerKey.KOMPOSISI.toString());
  }

  static Future<void> removeVariable() async {
    final box = GetStorage();
    await box.remove(CacheManagerKey.DATAVARIABEL.toString());
  }

  static Future<void> removeAtribut() async {
    final box = GetStorage();
    await box.remove(CacheManagerKey.DATAATRIBUT.toString());
  }

  static Future<void> removeClass() async {
    final box = GetStorage();
    await box.remove(CacheManagerKey.DATACLASS.toString());
  }

  static void saveTestingItem(List<Map<String, dynamic>> list) {
    final box = GetStorage();
    String jsonString = jsonEncode(list);
    box.write(CacheManagerKey.TESTINGITEM.toString(), jsonString);
  }

  static List<Map<String, dynamic>> loadTestingItem() {
    final box = GetStorage();
    String jsonString =
        box.read<String>(CacheManagerKey.TESTINGITEM.toString()) ?? "[]";
    List<dynamic> jsonDecoded = jsonDecode(jsonString);

    return List<Map<String, dynamic>>.from(
        jsonDecoded.map((item) => Map<String, dynamic>.from(item)));
  }

  static Future<void> removeTestingItem() async {
    final box = GetStorage();
    await box.remove(CacheManagerKey.TESTINGITEM.toString());
  }

  //! itemset 1
  static void saveItemSet(String data) {
    final box = GetStorage();
    box.write(CacheManagerKey.ITEMSET.toString(), data);
  }

  static String? loadItemSet() {
    final box = GetStorage();
    return box.read(CacheManagerKey.ITEMSET.toString());
  }
}

enum CacheManagerKey {
  DATAVARIABEL,
  DATAATRIBUT,
  DATACLASS,
  DATATITLE,
  DATADESC,
  KNNJUMLAHK,
  KOMPOSISI,
  TESTINGITEM,
  SUPPORT,
  CONFIDANCT,
  ITEMSET,
  CONFIDANCTTERBAIK,
}
