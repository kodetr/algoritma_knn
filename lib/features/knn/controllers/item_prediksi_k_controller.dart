import 'dart:convert';
import 'dart:math';

import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/routes/app_pages.dart';
import 'package:algoritma_knn/shared/snackbar.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:sqflite/sqflite.dart';

class ItemPrediksiKController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  Rx<num> hasilPrediksi = Rx<num>(0);
  RxString hasilPrediksiLabel = ''.obs;

  List<PlutoRow> rows = <PlutoRow>[].obs;
  PlutoGridStateManager? stateManager;

  final jumlahKContoller = TextEditingController();

  @override
  void onInit() {
    jumlahKContoller.text = CacheManager.loadDataKNNJUMLAHK() ?? '3';
    super.onInit();
  }

  @override
  void dispose() {
    jumlahKContoller.dispose();
    super.dispose();
  }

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

  //? ---------------------------------------------------------------
  //? normalisasi data Training
  //? ---------------------------------------------------------------

  // Map<String, dynamic> findMinMax(List<Map<String, dynamic>> data) {
  //   Map<String, dynamic> minMax = {};

  //   for (var sample in data) {
  //     sample.forEach((key, value) {
  //       if (!minMax.containsKey(key)) {
  //         minMax[key] = {'min': value, 'max': value};
  //       } else {
  //         if (value < minMax[key]['min']) {
  //           minMax[key]['min'] = value;
  //         }
  //         if (value > minMax[key]['max']) {
  //           minMax[key]['max'] = value;
  //         }
  //       }
  //     });
  //   }

  //   return minMax;
  // }

  //? ---------------------------------------------------------------
  //? normalisasi data Testing
  //? ---------------------------------------------------------------

  // Fungsi untuk menghitung Euclidean distance yang disesuaikan
  double euclideanDistanceCustom(Map<String, dynamic> sample1,
      Map<String, dynamic> sample2, List<String> keys) {
    var squareSum = 0.0;
    for (var key in keys) {
      // Penanganan untuk fitur numerik
      if (sample1[key] is double && sample2[key] is double) {
        squareSum += pow(sample1[key] - sample2[key], 2);
      }
      // Penanganan untuk fitur kategori, asumsikan sudah diubah menjadi numerik
      else if (sample1[key] is int && sample2[key] is int) {
        // Misal, menggunakan jarak sederhana atau metode lain
        squareSum += (sample1[key] != sample2[key]) ? 1 : 0;
      }
    }
    return sqrt(squareSum);
  }

  //! ---------------------------------------------------------------
  //! prediksi satu data testing
  //! ---------------------------------------------------------------

  num euclideanDistance(List<num> a, List<num> b) {
    num sum = 0;
    for (int i = 0; i < a.length; i++) {
      sum += pow(a[i] - b[i], 2);
    }
    return sqrt(sum);
  }

  Future<void> saveDistanceItem(BuildContext context) async {
    List<List<num>> training = await dataTraining();
    List<num> testing = dataTesting();

    List<num> setData = [];
    for (var point in training) {
      num distance = euclideanDistance(testing, point.sublist(0, point.length));

      setData.add(distance);
    }

    loadDataListDistanceItem(context, setData);
  }

  Future<void> loadDataListDistanceItem(
      BuildContext context, List<num> setData) async {
    Database db = await database.db;

    List<Map<String, dynamic>> fetchedData = await readDataTraining();
    if (fetchedData.length == setData.length) {
      for (int i = 0; i < fetchedData.length; i++) {
        fetchedData[i]['distance'] = setData[i];
      }
    }

    fetchedData.sort((a, b) => a['distance'].compareTo(b['distance']));

    String jsonString = jsonEncode(fetchedData);
    await db.transaction((txn) async {
      await txn.delete(TBLEUCLIDIAN);
      await txn.insert(
        TBLEUCLIDIAN,
        {
          'data_euclidian': jsonString,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      CustomSnackBar.showToast(context, "Proses selesai");
      Navigator.pushNamed(context, Routes.ITEMPREDIKSI);
    });
  }

  String loadJumlahTesting() {
    List<Map<String, dynamic>> data = CacheManager.loadTestingItem();

    return '${data.length}';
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
}
