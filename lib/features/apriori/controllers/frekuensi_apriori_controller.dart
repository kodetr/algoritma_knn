import 'dart:convert';

import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:sqflite/sqflite.dart';

class FrekuensiAprioriController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  Map<String, int> mapApriori = <String, int>{}.obs;

  @override
  void onInit() {
    loadTabular();
    super.onInit();
  }

  Future<void> loadTabular() async {
    Database db = await database.db;

    final List<Map<String, dynamic>> data = await db.query(TBLDATAAPRIORI);
    List<dynamic> apriori = jsonDecode(data.first['data_apriori']);
    //! item
    Set<String> allItems = {};
    for (var transaction in apriori) {
      allItems.add(transaction[CacheManager.loadDataAtribut()![1]]);
    }

    //! frekuensi
    final List<Map<String, dynamic>> maps = await db.query(TBLTABULAR);
    if (maps.isNotEmpty) {
      String jsonStr = maps.first['data_tabular'];
      List<dynamic> tempTabular = jsonDecode(jsonStr);
      List<List<dynamic>> listtabular = tempTabular
          .map<List<dynamic>>((item) => List<dynamic>.from(item))
          .toList();

      // Menghapus kolom pertama dan mengonversi sisanya ke int
      List<List<int>> tabular = listtabular.map((sublist) {
        // Menghapus elemen pertama dan mengonversi sisanya ke int
        return sublist.sublist(1).map<int>((item) => int.parse(item)).toList();
      }).toList();

      // Menentukan jumlah kolom data (mengurangi satu untuk mengabaikan kolom identifikasi)
      int numColumns = tabular[0].length;

      // Inisialisasi list frekuensi dengan nol untuk setiap kolom (kecuali kolom identifikasi)
      List<int> frequencyApriori = List.filled(numColumns, 0);

      // Iterasi melalui setiap baris dan kolom (kecuali kolom pertama)
      for (var row in tabular) {
        for (int col = 0; col < tabular[0].length; col++) {
          if (row[col] == 1) {
            frequencyApriori[
                col]++; // Perhatikan `col` untuk menyesuaikan indeks
          }
        }
      }

      for (int i = 0; i < frequencyApriori.length; i++) {
        mapApriori[allItems.toList()[i]] = frequencyApriori[i];
        // print("Kolom ${i + 1}: ${frequencyApriori[i]}");
      }
      // Mengubah Map menjadi List of MapEntries dan mengurutkannya
      var sortedEntries = mapApriori.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));

      // Membuat Map baru dari entries yang sudah diurutkan
      mapApriori = Map.fromEntries(sortedEntries);

      print(mapApriori);
    }
  }
}
