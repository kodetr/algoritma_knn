import 'dart:convert';

import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:get/get.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:sqflite/sqlite_api.dart';

class TabelRulesAprioriController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  PlutoGridStateManager? stateManager;

  List<PlutoRow> rows = <PlutoRow>[].obs;
  var mapTabular = <String, int>{}.obs;

  @override
  void onInit() {
    loadTabular();
    loadFrekuensi();
    itemSet3();
    super.onInit();
  }

  List<String> getDBLabel() {
    List<String> data = [];
    if (int.parse(CacheManager.loadDataKNNJUMLAHK().toString()) == 1) {
      data = ['Item1', 'Frek', 'Supp', 'Conf'];
    } else if (int.parse(CacheManager.loadDataKNNJUMLAHK().toString()) == 2) {
      data = ['Item1', 'Item2', 'Frek', 'Supp', 'Conf', 'Liftratio'];
    } else if (int.parse(CacheManager.loadDataKNNJUMLAHK().toString()) == 3) {
      data = ['Item1', 'Item2', 'Item3', 'Frek', 'Supp', 'Conf', 'Liftratio'];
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

        print(itemCounts);
      } else if (int.parse(CacheManager.loadDataKNNJUMLAHK().toString()) == 2) {
        //! -----------------------------------------------------------------------
        //! FREKUENSI 2
        //! -----------------------------------------------------------------------
        Map<String, int> itemCounts = {};

        for (var entry in dataList) {
          String item1 = entry["Item1"]!;
          String item2 = entry["Item2"]!;
          String key = "";
          if (CacheManager.loadItemSet() == 'AB') {
            key = "$item1,$item2";
          } else {
            key = "$item2,$item1";
          }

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
          dynamic liftratioFormat =
              suppFormat / (mapTabular[sp[0]]! * mapTabular[sp[1]]!);
          dynamic supp = 0;
          dynamic conf = 0;
          dynamic litratio = 0;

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

          if (confFormat == confFormat.toInt()) {
            conf = confFormat.toInt();
          } else {
            // Jika tidak, cetak dengan dua desimal
            conf = confFormat.toStringAsFixed(2);
          }

          if (liftratioFormat == liftratioFormat.toInt()) {
            litratio = liftratioFormat.toInt();
          } else {
            // Jika tidak, cetak dengan dua desimal
            litratio = liftratioFormat.toStringAsFixed(2);
          }

          // print(itemCountsA);

          data.add({
            "Item1": sp[0],
            "Item2": sp[1],
            "Frek": frequency,
            "Supp": '$supp%',
            "Conf": '$conf',
            "Liftratio": '$litratio'
          });
        });

        // print(itemCounts);
      } else if (int.parse(CacheManager.loadDataKNNJUMLAHK().toString()) == 3) {
        //! -----------------------------------------------------------------------
        //! FREKUENSI 3
        //! -----------------------------------------------------------------------
        Map<String, int> itemCounts = {};
        Map<String, int> itemCounts2 = {};

        for (var entry in dataList) {
          String itemA = entry["Item1"]!;
          String itemB = entry["Item2"]!;
          String itemC = entry["Item3"]!;
          String key = '';
          String key2 = '';

          if (CacheManager.loadItemSet() == 'AB_C') {
            key = "$itemA,$itemB,$itemC";
            print(key);
            key2 = "$itemA,$itemB";
          } else if (CacheManager.loadItemSet() == 'BC_A') {
            key = "$itemB,$itemC,$itemA";
            key2 = "$itemB,$itemC";
          } else if (CacheManager.loadItemSet() == 'AC_B') {
            key = "$itemA,$itemC,$itemB";
            key2 = "$itemA,$itemC";
          } else if (CacheManager.loadItemSet() == 'A_BC') {
            key = "$itemA,$itemB,$itemC";
            key2 = itemA;
          } else if (CacheManager.loadItemSet() == 'B_CA') {
            key = "$itemB,$itemC,$itemA";
            key2 = itemB;
          } else if (CacheManager.loadItemSet() == 'C_BA') {
            key = "$itemC,$itemB,$itemA";
            key2 = itemC;
          }

          //! coding disii

          if (itemCounts.containsKey(key)) {
            itemCounts[key] = itemCounts[key]! + 1;
          } else {
            itemCounts[key] = 1;
          }
          if (itemCounts2.containsKey(key2)) {
            itemCounts2[key2] = itemCounts2[key2]! + 1;
          } else {
            itemCounts2[key2] = 1;
          }
        }

        // print(itemCounts);

        // itemCounts.forEach((item, frequency) {
        //   List<dynamic> sp = item.split(',');
        //   data.add({"Item1": sp[0], "Item2": sp[1], "Frek": frequency});
        // });

        //! -----------------------------------------------------------------------
        //! SUPPORT & CONFIDENT 3
        //! -----------------------------------------------------------------------
        // itemCounts2.forEach((item, frequency) {
        //   dynamic suppFormat = ((frequency / allCustomers.length) * 100);
        //   print(suppFormat);
        // });

        itemCounts.forEach((item, frequency) {
          List<dynamic> sp = item.split(',');

          dynamic suppFormat = ((frequency / allCustomers.length) * 100);

          //! ANTESEDEN (A)    |      KONSEKUEN (B)
          //!-----------------------------------------
          //! A  B | A  B | A  B | A B  | A B  | A B
          //!-----------------------------------------
          //! AB_C | BC_A | AC_B | A_BC | B_CA | C_BA

          // A,B,C
          // dynamic confFormat = ((frequency / mapTabular[sp[0]]!));

          int? support = itemCounts2['${sp[0]},${sp[1]}'];

          dynamic confFormat = ((frequency / support!));

          dynamic liftratioFormat =
              suppFormat / (mapTabular[sp[0]]! * mapTabular[sp[1]]!);

          dynamic supp = 0;
          dynamic conf = 0;
          dynamic litratio = 0;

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

          if (liftratioFormat == liftratioFormat.toInt()) {
            litratio = liftratioFormat.toInt();
          } else {
            // Jika tidak, cetak dengan dua desimal
            litratio = liftratioFormat.toStringAsFixed(2);
          }

          data.add({
            "Item1": sp[0],
            "Item2": sp[1],
            "Item3": sp[2],
            "Frek": frequency,
            "Supp": '$supp%',
            "Conf": '$conf',
            "Liftratio": '$litratio'
          });

          // print(data);
        });
      }
      // print(data);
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

      print(mapTabular);
    }
  }

  void itemSet3() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLSCANING);
    List<dynamic> dataList = jsonDecode(maps.first['data_scanig']);
    print(dataList);
    // List<Transaction> transactions = [];

    var transactions = [
      Transaction({"Roti", "Mentega", "Madu"}, "TR01"),
      Transaction({"Roti", "Mentega", "Madu"}, "TR07"),
      Transaction({"Roti", "Mentega", "Cokelat"}, "TR07"),
      Transaction({"Roti", "Mentega", "Cokelat"}, "TR08"),
      Transaction({"Roti", "Madu", "Air Mineral"}, "TR09"),
      Transaction({"Roti", "Madu", "Cokelat"}, "TR07"),
      Transaction({"Mentega", "Madu", "Cokelat"}, "TR04"),
      Transaction({"Mentega", "Madu", "Cokelat"}, "TR07")
    ];

    var calculator = AssociationRuleCalculator(transactions);
    // Menghitung untuk kombinasi (Roti, Mentega) -> Madu
    var supportabC = calculator.getSupport({"Roti", "Mentega", "Madu"});
    var confidenceabC = calculator.getConfidence({"Roti", "Mentega"}, {"Madu"});
    var liftabC = calculator.getLift({"Roti", "Mentega"}, {"Madu"});

    print("Support (Roti, Mentega -> Madu): $supportabC");
    print("Confidence (Roti, Mentega -> Madu): $confidenceabC");
    print("Lift (Roti, Mentega -> Madu): $liftabC");
  }
}

class Transaction {
  Set<String> items;
  String transactionId;

  Transaction(this.items, this.transactionId);
}

class AssociationRuleCalculator {
  List<Transaction> transactions;

  AssociationRuleCalculator(this.transactions);

  double getSupport(Set<String> items) {
    int count = transactions
        .where((t) => items.every((item) => t.items.contains(item)))
        .length;
    return count / transactions.length.toDouble();
  }

  double getConfidence(Set<String> antecedent, Set<String> consequent) {
    Set<String> unionSet = {...antecedent, ...consequent};
    double supportUnion = getSupport(unionSet);
    double supportAntecedent = getSupport(antecedent);
    return supportUnion / supportAntecedent;
  }

  double getLift(Set<String> antecedent, Set<String> consequent) {
    double confidence = getConfidence(antecedent, consequent);
    double supportConsequent = getSupport(consequent);
    return confidence / supportConsequent;
  }
}
