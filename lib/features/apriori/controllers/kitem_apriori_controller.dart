import 'dart:collection';
import 'dart:convert';

import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:sqflite/sqlite_api.dart';

class KItemAprioriController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  final jumlahKContoller = TextEditingController();
  final itemsetContoller = TextEditingController();

  @override
  void onInit() {
    jumlahKContoller.text = CacheManager.loadDataKNNJUMLAHK() ?? '1';
    itemsetContoller.text = CacheManager.loadItemSet() ?? '3';
    super.onInit();
  }

  void btntest() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> data = await db.query(TBLDATAAPRIORI);
    if (data.isNotEmpty) {
      List<dynamic> transactions = jsonDecode(data.first['data_apriori']);
      Set<String> allItems = {};
      for (var transaction in transactions) {
        allItems.add(transaction[CacheManager.loadDataAtribut()![1]]);
      }

      List<Set<String>> Itemsets =
          combine(allItems.toList(), int.parse(jumlahKContoller.text));
      Itemsets.forEach(print);
    }
  }

// Fungsi untuk menggabungkan elemen-elemen dalam list untuk membentuk set dengan ukuran k
  List<Set<String>> combine(List<String> items, int k) {
    List<Set<String>> result = [];
    generateCombinations(items, k, [], 0, result);
    return result;
  }

// Fungsi rekursif untuk menghasilkan kombinasi
  void generateCombinations(List<String> items, int k, List<String> current,
      int index, List<Set<String>> result) {
    if (current.length == k) {
      result.add(current.toSet());
      return;
    }

    for (int i = index; i < items.length; i++) {
      current.add(items[i]);
      generateCombinations(items, k, current, i + 1, result);
      current.removeLast();
    }
  }
}
