import 'dart:convert';

import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:sqflite/sqflite.dart';

class ConfusionController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  PlutoGridStateManager? stateManager;

  List<PlutoRow> rows = <PlutoRow>[].obs;
  RxString jsonPrediksi = ''.obs;

  RxInt tp = 0.obs; // True Positives
  RxInt tn = 0.obs; // True Negatives
  RxInt fp = 0.obs; // False Positives
  RxInt fn = 0.obs; // False Negatives

  @override
  void onInit() {
    loadPrediksi();
    super.onInit();
  }

  List<dynamic> getDBConfusion() {
    final List<dynamic> data = CacheManager.loadDataClass() ?? [];
    return data;
  }

  Future<void> loadPrediksi() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLPREDIKSI);
    if (maps.isNotEmpty) {
      List<Map<String, dynamic>> listData = List<Map<String, dynamic>>.from(
          jsonDecode(maps.first['data_prediksi']));

      String positiveClass =
          CacheManager.loadDataClass()![0]; // Define the positive class
      String negativeClass =
          CacheManager.loadDataClass()![1]; // Define the negative class

      tp.value = countData(listData, positiveClass, positiveClass);
      tn.value = countData(listData, negativeClass, negativeClass);
      fn.value = countData(listData, positiveClass, negativeClass);
      fp.value = countData(listData, negativeClass, positiveClass);
    }
  }

  // int countTP(List<Map<String, dynamic>> data, String positiveClass) {
  //   return data
  //       .where((item) =>
  //           item['Kelas Actual'] == positiveClass &&
  //           item['Kelas Prediksi'] == positiveClass)
  //       .length;
  // }

  // int countTN(List<Map<String, dynamic>> data, String negativeClass) {
  //   return data
  //       .where((item) =>
  //           item['Kelas Actual'] == negativeClass &&
  //           item['Kelas Prediksi'] == negativeClass)
  //       .length;
  // }

  // int countFP(List<Map<String, dynamic>> data, String positiveClass,
  //     String negativeClass) {
  //   return data
  //       .where((item) =>
  //           item['Kelas Actual'] == negativeClass &&
  //           item['Kelas Prediksi'] == positiveClass)
  //       .length;
  // }

  int countData(List<Map<String, dynamic>> data, String positiveClass,
      String negativeClass) {
    return data
        .where((item) =>
            item['Kelas Actual'] == positiveClass &&
            item['Kelas Prediksi'] == negativeClass)
        .length;
  }
}
