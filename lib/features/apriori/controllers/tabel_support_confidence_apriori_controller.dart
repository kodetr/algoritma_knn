import 'dart:collection';
import 'dart:convert';

import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:sqflite/sqlite_api.dart';

class TabelSupportConfidenceAprioriController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  PlutoGridStateManager? stateManager;
  List<PlutoRow> rows = <PlutoRow>[].obs;
  var mapTabular = <String, int>{}.obs;
  List<Map<String, String>> mapItemset2 = [];

  @override
  void onInit() {
    loadTabular();
    loadItemset2();
    loadFrekuensi();
    super.onInit();
  }

  List<String> getDBLabel() {
    List<String> data = [];
    if (int.parse(CacheManager.loadDataKNNJUMLAHK().toString()) == 1) {
      data = ['Item1', 'Frek', 'Supp', 'Conf'];
    } else if (int.parse(CacheManager.loadDataKNNJUMLAHK().toString()) == 2) {
      data = ['Item1', 'Item2', 'Frek', 'Supp', 'Conf'];
    } else if (int.parse(CacheManager.loadDataKNNJUMLAHK().toString()) == 3) {
      data = ['Item1', 'Item2', 'Item3', 'Frek', 'Supp', 'Conf'];
    }

    return data;
  }

  List<PlutoColumn> getColumnsLabels(List<String> columnNames) {
    return columnNames
        .map(
          (name) => PlutoColumn(
            title: name,
            field: name,
            type: PlutoColumnType.text(),
          ),
        )
        .toList();
  }

  Future<List<PlutoRow>> getRowsFromData() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLSCANING);
    List<dynamic> dataList = jsonDecode(maps.first['data_scanig']);

    List<Map<String, String>> dataMaps = [];
    for (var item in dataList) {
      if (item is Map) {
        Map<String, String> stringMap = item.map((key, value) {
          // Ensure both key and value are strings
          return MapEntry(key.toString(), value.toString());
        });
        dataMaps.add(stringMap);
      } else {
        // Optionally handle or log non-map items
        print('Item is not a Map: $item');
      }
    }

    //! -----------------------------------------------------------------------
    //! JUMLAH TRANSAKSI
    //! -----------------------------------------------------------------------
    final List<Map<String, dynamic>> data = await db.query(TBLDATAAPRIORI);
    List<dynamic> mapsApriori = jsonDecode(data.first['data_apriori']);
    Set<String> allCustomers = {};
    for (var transaction in mapsApriori) {
      allCustomers.add(transaction[CacheManager.loadDataAtribut()![0]]);
    }
    //! -----------------------------------------------------------------------

    if (dataList.isNotEmpty) {
      List<Map<String, dynamic>> data = [];

      data.clear();
      if (int.parse(CacheManager.loadDataKNNJUMLAHK().toString()) == 1) {
        //! -----------------------------------------------------------------------
        //! FREKUENSI 1
        //! -----------------------------------------------------------------------
        Map<String, int> itemCounts = {};
        for (var entry in dataList) {
          itemCounts[entry["Item1"]!] = (itemCounts[entry["Item1"]!] ?? 0) + 1;
        }

        // itemCounts.forEach((item, frequency) {
        //   data.add({"Item1": item, "Frek": frequency});
        // });

        //! -----------------------------------------------------------------------
        //! SUPPORT & CONFIDENT 1
        //! -----------------------------------------------------------------------
        itemCounts.forEach((item, frequency) {
          dynamic suppFormat = ((frequency / allCustomers.length) * 100);

          dynamic supp = 0;
          int conf = frequency ~/ frequency;

          if (suppFormat == suppFormat.toInt()) {
            supp = suppFormat.toInt();
          } else {
            // Jika tidak, cetak dengan dua desimal
            supp = suppFormat.toStringAsFixed(2);
          }

          data.add({
            "Item1": item,
            "Frek": frequency,
            "Supp": '$supp%',
            "Conf": '$conf'
          });
        });

        // print(itemCounts);
      } else if (int.parse(CacheManager.loadDataKNNJUMLAHK().toString()) == 2) {
        //! -----------------------------------------------------------------------
        //! FREKUENSI 2
        //! -----------------------------------------------------------------------
        Map<String, int> itemCounts = {};

        for (var entry in dataList) {
          String item1 = entry["Item1"]!;
          String item2 = entry["Item2"]!;
          String key =
              "$item1,$item2"; // Membuat kunci unik untuk setiap kombinasi item

          if (itemCounts.containsKey(key)) {
            itemCounts[key] = itemCounts[key]! + 1;
          } else {
            itemCounts[key] = 1;
          }
        }

        // itemCounts.forEach((item, frequency) {
        //   List<dynamic> sp = item.split(',');
        //   data.add({"Item1": sp[0], "Item2": sp[1], "Frek": frequency});
        // });

        //! -----------------------------------------------------------------------
        //! SUPPORT & CONFIDENT 2
        //! -----------------------------------------------------------------------

        itemCounts.forEach((item, frequency) {
          List<dynamic> sp = item.split(',');

          dynamic suppFormat = ((frequency / allCustomers.length) * 100);
          dynamic confFormat = ((frequency / mapTabular[sp[0]]!));

          dynamic supp = 0;
          dynamic conf = 0;

          if (suppFormat == suppFormat.toInt()) {
            supp = suppFormat.toInt();
          } else {
            // Jika tidak, cetak dengan dua desimal
            supp = suppFormat.toStringAsFixed(2);
          }

          if (confFormat == confFormat.toInt()) {
            conf = confFormat.toInt();
          } else {
            // Jika tidak, cetak dengan dua desimal
            conf = confFormat.toStringAsFixed(2);
          }

          // print(itemCountsA);

          data.add({
            "Item1": sp[0],
            "Item2": sp[1],
            "Frek": frequency,
            "Supp": '$supp%',
            "Conf": '$conf'
          });
        });

        // print(itemCounts);
      } else if (int.parse(CacheManager.loadDataKNNJUMLAHK().toString()) == 3) {
        //! -----------------------------------------------------------------------
        //! FREKUENSI & CONFIDEN 3
        //! -----------------------------------------------------------------------
        var itemCount = _countItemsets(dataMaps);
        data = _calculateRuleConfidences(allCustomers, mapItemset2, itemCount);
        print(itemCount);
        print('--------------------');
        print(data);
      }

      data.sort((a, b) => b['Frek'].compareTo(a['Frek']));

      // filter khusun supp dan conf
      var filter = data.where((item) {
        var supportValue =
            int.parse(item['Supp'].toString().replaceAll('%', ''));
        var confidenceValue = double.parse(item['Conf'].toString());
        return supportValue >=
                int.parse(CacheManager.loadDataSupport().toString()) &&
            confidenceValue >=
                double.parse(CacheManager.loadDataConfidenct().toString());
      }).toList();

      return filter.map((rowData) {
        final cells = rowData.map((key, value) {
          return MapEntry(key, PlutoCell(value: value));
        });
        return PlutoRow(cells: cells);
      }).toList();
    } else {
      return [];
    }
  }

  void loadFrekuensi() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLSCANING);
    if (maps.isNotEmpty) {
      List<dynamic> data = jsonDecode(maps.first['data_scanig']);

      // Dictionary untuk menghitung frekuensi setiap item
      Map<String, int> itemCounts = {};

      for (var entry in data) {
        itemCounts[entry["Item1"]!] = (itemCounts[entry["Item1"]!] ?? 0) + 1;
      }

      // print("$itemCounts");
    }
  }

  Map<List<String>, int> _countItemsets(
      List<Map<String, String>> transactions) {
    var itemsets = HashSet<List<String>>();
    for (var transaction in transactions) {
      // String data =
      //     '${transaction['Item1']},${transaction['Item2']},${transaction['Item3']}';
      List<String> items = [
        transaction['Item1']!,
        transaction['Item2']!,
        transaction['Item3']!,
      ];
      // items.sort();
      itemsets.add(items);
    }
    // print(itemsets);

    var itemCount = <List<String>, int>{};

    for (var itemset in itemsets) {
      var itemSet = Set.from(itemset); // Mengubah itemset menjadi Set
      var count = transactions.where((transaction) {
        var transactionSet =
            Set.from(transaction.values); // Mengubah transaction menjadi Set
        return transactionSet.containsAll(
            itemSet); // Memeriksa apakah transaction mengandung semua elemen dari itemSet
      }).length;

      itemCount[itemset] = count;
    }
    // print(itemCount);

    return itemCount;
  }

  List<Map<String, dynamic>> _calculateRuleConfidences(
      Set<String> allCustomers,
      List<Map<String, String>> transactions,
      Map<List<String>, int> itemCount) {
    List<Map<String, dynamic>> data = [];

    var totalTransactions = allCustomers.length;
    // print(allCustomers.length);
    // Calculate confidence for each rule based on the itemset counts
    itemCount.forEach((itemset, frekuensi) {
      // print(itemset);
      Map<String, dynamic> ruleConfidences = {};

      var supportABC = frekuensi / totalTransactions;

      // Confidence for AB => C
      var countAB = transactions
          .where((t) =>
              t.values.contains(itemset[0]) && t.values.contains(itemset[1]))
          .length;

      var supportAB = countAB / totalTransactions;

      // ruleConfidences['${itemset[0]}, ${itemset[1]} => ${itemset[2]}'] =
      //     supportABC / supportAB;

      ruleConfidences["Item1"] = itemset[0];
      ruleConfidences["Item2"] = itemset[1];
      ruleConfidences["Item3"] = itemset[2];
      ruleConfidences["Frek"] = frekuensi;
      ruleConfidences["Supp"] =
          '${((frekuensi / totalTransactions) * 100).round()}%'; //format.format(myNumber);
      ruleConfidences["Conf"] = (supportABC / supportAB).toStringAsFixed(2);

      // Add other rules similarly
      // Example for BC => A
      // var countBC = transactions
      //     .where((t) =>
      //         t.values.contains(itemset[1]) && t.values.contains(itemset[2]))
      //     .length;
      // var supportBC = countBC / totalTransactions;
      // ruleConfidences['${itemset[1]}, ${itemset[2]} => ${itemset[0]}'] =
      //     supportABC / supportBC;

      // Continue similarly for AC => B, A => BC, B => CA, C => BA
      data.add(ruleConfidences);
    });

    // hapus duplikat data sama
    Set<String> uniqueData = {};
    List<Map<String, dynamic>> uniqueItemList = [];
    for (var item in data) {
      String itemKey =
          item.toString(); // Convert map to string to use as a key in Set
      if (uniqueData.add(itemKey)) {
        // Set.add returns true if item was added (i.e., it was not a duplicate)
        uniqueItemList.add(item);
      }
    }

    return uniqueItemList;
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
        mapTabular[allItems.toList()[i]] = frequencyApriori[i];
        // print("Kolom ${i + 1}: ${frequencyApriori[i]}");
      }

      // print(mapTabular);
    }
  }

  void loadItemset2() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLSCANING_BACKUP);
    List<dynamic> dataList = jsonDecode(maps.first['data_scanig']);

    for (var item in dataList) {
      if (item is Map) {
        Map<String, String> stringMap = item.map((key, value) {
          // Ensure both key and value are strings
          return MapEntry(key.toString(), value.toString());
        });
        mapItemset2.add(stringMap);
      } else {
        // Optionally handle or log non-map items
        print('Item is not a Map: $item');
      }
    }
  }
}
