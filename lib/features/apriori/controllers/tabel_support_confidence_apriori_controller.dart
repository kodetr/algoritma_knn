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

  @override
  void onInit() {
    loadData();
    loadFrekuensi();
    super.onInit();
  }

  List<String> getDBLabel() {
    List<String> data = [];
    if (int.parse(CacheManager.loadDataKNNJUMLAHK().toString()) == 1) {
      data = ['Item1', 'Frek', 'Supp'];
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

    //! -----------------------------------------------------------------------
    //! JUMLAH TRANSAKSI
    //! -----------------------------------------------------------------------
    Set<String> allCustomers = {};
    for (var transaction in dataList) {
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
        //! SUPPORT 1
        //! -----------------------------------------------------------------------
        itemCounts.forEach((item, frequency) {
          dynamic suppFormat = ((frequency / allCustomers.length) * 100);

          dynamic supp = 0;

          if (suppFormat == suppFormat.toInt()) {
            supp = suppFormat.toInt();
          } else {
            // Jika tidak, cetak dengan dua desimal
            supp = suppFormat.toStringAsFixed(2);
          }

          data.add({"Item1": item, "Frek": frequency, "Supp": '$supp%'});
        });
        //! -----------------------------------------------------------------------
        //! CONFIDENT 1
        //! -----------------------------------------------------------------------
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

        print(itemCounts);

        // itemCounts.forEach((item, frequency) {
        //   List<dynamic> sp = item.split(',');
        //   data.add({"Item1": sp[0], "Item2": sp[1], "Frek": frequency});
        // });

        //! -----------------------------------------------------------------------
        //! SUPPORT 2
        //! -----------------------------------------------------------------------

        itemCounts.forEach((item, frequency) {
          dynamic suppFormat = ((frequency / allCustomers.length) * 100);

          dynamic supp = 0;

          if (suppFormat == suppFormat.toInt()) {
            supp = suppFormat.toInt();
          } else {
            // Jika tidak, cetak dengan dua desimal
            supp = suppFormat.toStringAsFixed(2);
          }

          List<dynamic> sp = item.split(',');
          data.add({
            "Item1": sp[0],
            "Item2": sp[1],
            "Frek": frequency,
            "Supp": '$supp%'
          });
        });

        //! -----------------------------------------------------------------------
        //! CONFIDENT 2
        //! -----------------------------------------------------------------------
      } else if (int.parse(CacheManager.loadDataKNNJUMLAHK().toString()) == 3) {
        //! -----------------------------------------------------------------------
        //! FREKUENSI 3
        //! -----------------------------------------------------------------------
        Map<String, int> itemCounts = {};

        for (var entry in dataList) {
          String item1 = entry["Item1"]!;
          String item2 = entry["Item2"]!;
          String item3 = entry["Item3"]!;
          String key =
              "$item1,$item2,$item3"; // Membuat kunci unik untuk setiap kombinasi item

          if (itemCounts.containsKey(key)) {
            itemCounts[key] = itemCounts[key]! + 1;
          } else {
            itemCounts[key] = 1;
          }
        }

        print(itemCounts);

        // itemCounts.forEach((item, frequency) {
        //   List<dynamic> sp = item.split(',');
        //   data.add({"Item1": sp[0], "Item2": sp[1], "Frek": frequency});
        // });

        //! -----------------------------------------------------------------------
        //! SUPPORT 3
        //! -----------------------------------------------------------------------

        itemCounts.forEach((item, frequency) {
          dynamic suppFormat = ((frequency / allCustomers.length) * 100);

          dynamic supp = 0;

          if (suppFormat == suppFormat.toInt()) {
            supp = suppFormat.toInt();
          } else {
            // Jika tidak, cetak dengan dua desimal
            supp = suppFormat.toStringAsFixed(2);
          }

          List<dynamic> sp = item.split(',');
          data.add({
            "Item1": sp[0],
            "Item2": sp[1],
            "Item3": sp[2],
            "Frek": frequency,
            "Supp": '$supp%'
          });
        });

        //! -----------------------------------------------------------------------
        //! CONFIDENT 3
        //! -----------------------------------------------------------------------
      }

      return data.map((rowData) {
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

  Future<void> loadData() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLSCANING);
    if (maps.isNotEmpty) {
      List<dynamic> dataList = jsonDecode(maps.first['data_scanig']);

      // print(dataList);
    }
  }
}
