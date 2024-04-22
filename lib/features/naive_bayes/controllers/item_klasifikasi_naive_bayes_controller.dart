import 'dart:convert';
import 'package:algoritma_knn/features/naive_bayes/models/model_atribut.dart';
import 'package:algoritma_knn/features/naive_bayes/models/model_class.dart';
import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/routes/app_pages.dart';
import 'package:algoritma_knn/shared/snackbar.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:sqflite/sqflite.dart';

class ItemKlasifikasiNaiveBayesController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  Rx<num> hasilPrediksi = Rx<num>(0);
  RxString hasilPrediksiLabel = ''.obs;

  List<PlutoRow> rows = <PlutoRow>[].obs;
  PlutoGridStateManager? stateManager;

  Future<List<Map<String, dynamic>>> readDataTraining() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps =
        await db.query(TBLTRAININGNAIVEBAYES);

    if (maps.isNotEmpty) {
      String json = maps.first['data_training'];
      List<dynamic> dataList = jsonDecode(json);
      return List<Map<String, dynamic>>.from(dataList);
    }

    return [];
  }

  List<num> dataTesting() {
    List<Map<String, dynamic>> fetchedData = CacheManager.loadTestingItem();
    List<Map<String, dynamic>> cleanedDataset = [];

    for (var entry in fetchedData) {
      Map<String, dynamic> newEntry = Map.from(entry);
      newEntry.remove('No');
      newEntry.remove('class');
      cleanedDataset.add(newEntry);
    }

    if (cleanedDataset.isNotEmpty) {
      List<num> testingSet = [];
      for (var item in cleanedDataset) {
        item.forEach((key, value) {
          num data = num.parse(value.toString());
          testingSet.add(data);
        });
      }
      return testingSet;
    }
    return [];
  }

  Future<List<String>> getDBLabel() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> data = await db.query(TBLVAR);

    final List<String> columnNames =
        data.map((row) => row['label_var'].toString()).toList();
    columnNames.remove('No');
    columnNames.remove('class');
    return columnNames;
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

  List<PlutoRow> getRowsFromData() {
    if (CacheManager.loadTestingItem().isNotEmpty) {
      List<Map<String, dynamic>> data = CacheManager.loadTestingItem();
      List<Map<String, dynamic>> cleanedDataset = [];

      for (var entry in data) {
        Map<String, dynamic> newEntry = Map.from(entry);
        newEntry.remove('No');
        newEntry.remove('class');
        cleanedDataset.add(newEntry);
      }

      return cleanedDataset.map((rowData) {
        final cells = rowData.map((key, value) {
          return MapEntry(key, PlutoCell(value: value));
        });
        return PlutoRow(cells: cells);
      }).toList();
    } else {
      return [];
    }
  }

  void saveProbabilitasClass(BuildContext context) async {
    List<Map<String, dynamic>> data = await readDataTraining();

    Map<String, int> classCount = {};

    for (var item in data) {
      String classValue = item['class'];
      classCount[classValue] = (classCount[classValue] ?? 0) + 1;
    }

    List<ModelClass> probalitasClass = [];

    // kelas | jumlah | prob_class
    //  ya       4       0.4

    classCount.forEach((key, value) {
      // print('$key: $value');

      ModelClass mo = ModelClass(
        labelClass: key,
        jumlah: value,
        prob_class: value / data.length,
      );

      probalitasClass.add(mo);
    });
    print(jsonEncode(probalitasClass.toList()));

    // proses save database
    String jsonString = jsonEncode(probalitasClass.toList());
    Database db = await database.db;
    await db.transaction((txn) async {
      await txn.delete(TBLPROBABILITASCLASS);
      await txn.insert(
        TBLPROBABILITASCLASS,
        {
          'data_class': jsonString,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      CustomSnackBar.showToast(context, "Proses selesai");
      Navigator.pushNamed(context, Routes.PROBABILITASCLASS);
    });
  }

  void saveProbabilitasAtribut(BuildContext context) async {
    List<Map<String, dynamic>> data = await readDataTraining();

    List<ModelAtribut> proAtribut = [];

    for (var item in data) {
      item.forEach((key, value) {
        proAtribut.add(ModelAtribut(
          atribut: key,
          subset: value,
          probAtribut: [],
        ));
      });
    }

    // // proses save database
    // String jsonString = jsonEncode('');
    // Database db = await database.db;
    // await db.transaction((txn) async {
    //   await txn.delete(TBLPROBABILITASATTRIBUT);
    //   await txn.insert(
    //     TBLPROBABILITASATTRIBUT,
    //     {
    //       'data_atribut': jsonString,
    //     },
    //     conflictAlgorithm: ConflictAlgorithm.replace,
    //   );

    CustomSnackBar.showToast(context, "Masih dalam pengembangan");
    //   // Navigator.pushNamed(context, Routes.PROBABILITASATRIBUT);
    // });
  }
}
