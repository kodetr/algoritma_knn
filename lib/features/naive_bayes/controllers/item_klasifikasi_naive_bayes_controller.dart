import 'dart:convert';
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
    final List<Map<String, dynamic>> maps = await db.query(TBLTRAINING);

    if (maps.isNotEmpty) {
      String json = maps.first['data_training'];
      List<dynamic> dataList = jsonDecode(json);
      return List<Map<String, dynamic>>.from(dataList);
    }

    return [];
  }

  Future<List<List<num>>> dataTraining() async {
    List<Map<String, dynamic>> fetchedData = await readDataTraining();
    List<List<num>> trainingSet = [];
    if (fetchedData.isNotEmpty) {
      for (var item in fetchedData) {
        List<num> numericValues = [];
        item.forEach((key, value) {
          if (key != 'class') {
            num data = num.parse(value.toString());
            numericValues.add(data);
          }
        });
        trainingSet.add(numericValues);
      }
      return trainingSet;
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
    //! proses belum selesai

    // proses save database
    String jsonString = jsonEncode('');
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
    //! proses belum selesai

    // proses save database
    String jsonString = jsonEncode('');
    Database db = await database.db;
    await db.transaction((txn) async {
      await txn.delete(TBLPROBABILITASATTRIBUT);
      await txn.insert(
        TBLPROBABILITASATTRIBUT,
        {
          'data_atribut': jsonString,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      CustomSnackBar.showToast(context, "Proses selesai");
      // Navigator.pushNamed(context, Routes.PROBABILITASATRIBUT);
    });
  }
}
