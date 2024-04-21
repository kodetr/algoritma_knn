import 'dart:convert';

import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/routes/app_pages.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:sqflite/sqlite_api.dart';

class ScaningAprioriController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  final jumlahKContoller = TextEditingController();
  final supportContoller = TextEditingController();
  final confidanceContoller = TextEditingController();
  final confidanceTerbaikContoller = TextEditingController();

  Map<String, List<int>> resultTabular = {};

  @override
  void onInit() {
    jumlahKContoller.text = CacheManager.loadDataKNNJUMLAHK() ?? '1';
    supportContoller.text = CacheManager.loadDataSupport() ?? '1';
    confidanceContoller.text = CacheManager.loadDataConfidenct() ?? '0.1';
    confidanceTerbaikContoller.text =
        CacheManager.loadDataConfidenctTerbaik() ?? '0.9';
    loadDataTabular();
    super.onInit();
  }

  void saveScaningDataset(List<Map<String, dynamic>> list) async {
    Database db = await database.db;

    String jsonString = jsonEncode(list);
    await db.transaction((txn) async {
      await txn.delete(TBLSCANING);
      await txn.insert(
        TBLSCANING,
        {
          'data_scanig': jsonString,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    });
  }

  void saveScaningDatasetBackup(List<Map<String, dynamic>> list) async {
    Database db = await database.db;

    String jsonString = jsonEncode(list);
    await db.transaction((txn) async {
      await txn.delete(TBLSCANING_BACKUP);
      await txn.insert(
        TBLSCANING_BACKUP,
        {
          'data_scanig': jsonString,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    });
  }

  void scaningDataset(BuildContext context) async {
    Database db = await database.db;
    final List<Map<String, dynamic>> data = await db.query(TBLDATAAPRIORI);
    if (data.isNotEmpty) {
      List<dynamic> maps = jsonDecode(data.first['data_apriori']);

      Set<String> allTransaksi = {};
      Set<String> allItems = {};

      for (var transaction in maps) {
        allTransaksi.add(transaction[CacheManager.loadDataAtribut()![0]]);
        allItems.add(transaction[CacheManager.loadDataAtribut()![1]]);
      }

      // allItems.toList().sort();
      // print(allItems);

      List<Set<String>> itemSets =
          combine(allItems.toList(), int.parse(jumlahKContoller.text));

      // Itemsets.forEach(print);
      // print(Itemsets);
      // print(resultTabular);
      switch (int.parse(jumlahKContoller.text)) {
        case 1:
          itemset1(itemSets, allTransaksi);
          break;
        case 2:
          itemset2(itemSets, allTransaksi);
          break;
        case 3:
          itemset3(itemSets, allTransaksi);
          break;
      }
      Navigator.pushNamed(context, Routes.TABELSCANINGAPRIORI);
    }
  }

  void itemset1(List<Set<String>> Itemsets, Set<String> allTransaksi) {
    List<Map<String, dynamic>> data = [];
    for (var set in Itemsets) {
      List<String> items = set.toList();
      String item1 = items[0];
      // Cek di setiap indeks
      for (int i = 0; i < resultTabular[item1]!.length; i++) {
        if (resultTabular[item1]![i] == 1) {
          Map<String, dynamic> map = {};
          map['Item1'] = item1;
          map[CacheManager.loadDataAtribut()![0]] = allTransaksi.toList()[i];
          // print('$item1 - ${allTransaksi.toList()[i]}');
          data.add(map);
        }
      }
    }
    // print(data);
    saveScaningDataset(data);
  }

  void itemset2(List<Set<String>> Itemsets, Set<String> allTransaksi) {
    List<Map<String, dynamic>> data = [];

    for (var set in Itemsets) {
      List<String> items = set.toList();
      String item1 = items[0];
      String item2 = items[1];

      // Cek di setiap indeks
      for (int i = 0; i < resultTabular[item1]!.length; i++) {
        if (resultTabular[item1]![i] == 1 && resultTabular[item2]![i] == 1) {
          Map<String, dynamic> map = {};
          map['Item1'] = item1;
          map['Item2'] = item2;
          map[CacheManager.loadDataAtribut()![0]] = allTransaksi.toList()[i];
          // print('$item1, $item2 - ${allTransaksi.toList()[i]}');
          data.add(map);
        }
      }
    }

    // print(data);
    saveScaningDataset(data);
    saveScaningDatasetBackup(data);
  }

  void itemset3(List<Set<String>> Itemsets, Set<String> allTransaksi) {
    List<Map<String, dynamic>> data = [];

    for (var set in Itemsets) {
      List<String> items = set.toList();
      String item1 = items[0];
      String item2 = items[1];
      String item3 = items[2];

      // Cek di setiap indeks
      for (int i = 0; i < resultTabular[item1]!.length; i++) {
        if (resultTabular[item1]![i] == 1 &&
            resultTabular[item2]![i] == 1 &&
            resultTabular[item3]![i] == 1) {
          Map<String, dynamic> map = {};
          map['Item1'] = item1;
          map['Item2'] = item2;
          map['Item3'] = item3;
          map[CacheManager.loadDataAtribut()![0]] = allTransaksi.toList()[i];
          // print('$item1, $item2, $item3 - ${allTransaksi.toList()[i]}');
          data.add(map);
        }
      }
    }
    // print(data);
    saveScaningDataset(data);
  }

  void loadDataTabular() async {
    Database db = await database.db;

    //! -----------------------------------------------------------------------
    //! DATA APRIORI
    //! -----------------------------------------------------------------------
    final List<Map<String, dynamic>> data = await db.query(TBLDATAAPRIORI);
    List<dynamic> apriori = jsonDecode(data.first['data_apriori']);
    Set<String> allItems = {};
    for (var transaction in apriori) {
      allItems.add(transaction[CacheManager.loadDataAtribut()![1]]);
    }
    //! -----------------------------------------------------------------------
    //! TABULAR
    //! -----------------------------------------------------------------------
    final List<Map<String, dynamic>> maps = await db.query(TBLTABULAR);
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
    //! -----------------------------------------------------------------------
    //! JADIKAN MAPING
    //! -----------------------------------------------------------------------
    // Membuat map kosong
    // Map<String, List<int>> resultTabular = {};
    // Mengisi map dengan key dari 'keys' dan values dari kolom yang sesuai di 'values'
    for (int i = 0; i < allItems.toList().length; i++) {
      List<int> columnValues = [];
      for (var row in tabular) {
        columnValues.add(row[i]);
      }
      resultTabular[allItems.toList()[i]] = columnValues;
    }
    //! -----------------------------------------------------------------------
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
