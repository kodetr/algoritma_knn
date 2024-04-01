import 'dart:convert';
import 'dart:math';
import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/routes/app_pages.dart';
import 'package:algoritma_knn/shared/snackbar.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:sqflite/sqflite.dart';

class ProcessingController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  // List<num> testingSeet = [];
  Rx<num> hasilPrediksi = Rx<num>(0);
  RxString hasilPrediksiLabel = ''.obs;
  // RxString komposisi = ''.obs;

  final jumlahKContoller = TextEditingController();

  @override
  void onInit() {
    jumlahKContoller.text = CacheManager.loadDataKNNJUMLAHK() ?? '3';
    // komposisi.value = 'Tidak Ada';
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

  Future<List<Map<String, dynamic>>> readDataTesting() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLTESTING);

    if (maps.isNotEmpty) {
      String json = maps.first['data_testing'];
      List<dynamic> dataList = jsonDecode(json);
      return List<Map<String, dynamic>>.from(dataList);
    }

    return [];
  }

  Future<List<Map<String, dynamic>>> readDataNorTraining() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLNORTRAINING);

    if (maps.isNotEmpty) {
      String json = maps.first['data_training'];
      List<dynamic> dataList = jsonDecode(json);
      return List<Map<String, dynamic>>.from(dataList);
    }

    return [];
  }

  Future<List<Map<String, dynamic>>> readDataNorTesting() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLNORTESTING);

    if (maps.isNotEmpty) {
      String json = maps.first['data_testing'];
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

  Future<List<num>> dataTesting() async {
    List<Map<String, dynamic>> fetchedData = await readDataTesting();
    if (fetchedData.isNotEmpty) {
      List<num> testingSet = [];
      for (var item in fetchedData) {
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

  Map<String, dynamic> findMinMax(List<Map<String, dynamic>> data) {
    Map<String, dynamic> minMax = {};

    for (var sample in data) {
      sample.forEach((key, value) {
        if (!minMax.containsKey(key)) {
          minMax[key] = {'min': value, 'max': value};
        } else {
          if (double.parse(value.toString()) <
              double.parse(minMax[key]['min'].toString())) {
            minMax[key]['min'] = value;
          }
          if (double.parse(value.toString()) >
              double.parse(minMax[key]['max'].toString())) {
            minMax[key]['max'] = value;
          }
        }
      });
    }

    return minMax;
  }

  Future<void> saveNorTraining(BuildContext context) async {
    List<Map<String, dynamic>> fetchedData = await readDataTraining();
    if (fetchedData.length > 1) {
      List<Map<String, dynamic>> cleanedDataset = [];

      for (var entry in fetchedData) {
        Map<String, dynamic> newEntry = Map.from(entry);
        newEntry.remove('No');
        newEntry.remove('class');
        cleanedDataset.add(newEntry);
      }

      List<Map<String, dynamic>> normalisasiDataset = [];
      Map<String, dynamic> maxmin = findMinMax(cleanedDataset);

      for (var element in cleanedDataset) {
        Map<String, dynamic> map = {};
        element.forEach((key, value) {
          double result = (double.parse(value.toString()) -
                  double.parse(maxmin[key]['min'].toString())) /
              (double.parse(maxmin[key]['max'].toString()) -
                  double.parse(maxmin[key]['min'].toString()));

          map.addEntries([MapEntry(key, result)]);
        });
        normalisasiDataset.add(map);
      }

      List<Map<String, dynamic>> dataBaru = [];
      for (int i = 0; i < normalisasiDataset.length; i++) {
        Map<String, dynamic> combinedEntry = Map.from(normalisasiDataset[i]);
        normalisasiDataset[i]['No'] = fetchedData[i]['No'];
        normalisasiDataset[i]['class'] = fetchedData[i]['class'];
        dataBaru.add(combinedEntry);
      }

      // proses save database
      String jsonString = jsonEncode(normalisasiDataset);
      Database db = await database.db;
      await db.transaction((txn) async {
        await txn.delete(TBLNORTRAINING);
        await txn.insert(
          TBLNORTRAINING,
          {
            'data_training': jsonString,
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );

        CustomSnackBar.showToast(context, "Proses selesai");
        Navigator.pushNamed(context, Routes.TRAININGNOR);
      });
    } else {
      CustomSnackBar.showToast(context, "Data Training harus lebih dari satu");
    }
  }

  //? ---------------------------------------------------------------
  //? normalisasi data Testing
  //? ---------------------------------------------------------------

  Future<void> saveNorTesting(BuildContext context) async {
    List<Map<String, dynamic>> fetchedData = await readDataTesting();
    if (fetchedData.length > 1) {
      List<Map<String, dynamic>> cleanedDataset = [];

      for (var entry in fetchedData) {
        Map<String, dynamic> newEntry = Map.from(entry);
        newEntry.remove('No');
        newEntry.remove('class');
        cleanedDataset.add(newEntry);
      }

      List<Map<String, dynamic>> normalisasiDataset = [];
      Map<String, dynamic> maxmin = findMinMax(cleanedDataset);

      for (var element in cleanedDataset) {
        Map<String, dynamic> map = {};
        element.forEach((key, value) {
          double result = (double.parse(value.toString()) -
                  double.parse(maxmin[key]['min'].toString())) /
              (double.parse(maxmin[key]['max'].toString()) -
                  double.parse(maxmin[key]['min'].toString()));

          map.addEntries([MapEntry(key, result)]);
        });
        normalisasiDataset.add(map);
      }

      List<Map<String, dynamic>> dataBaru = [];
      for (int i = 0; i < normalisasiDataset.length; i++) {
        Map<String, dynamic> combinedEntry = Map.from(normalisasiDataset[i]);
        normalisasiDataset[i]['No'] = fetchedData[i]['No'];
        normalisasiDataset[i]['class'] = fetchedData[i]['class'];
        dataBaru.add(combinedEntry);
      }

      // proses save database
      String jsonString = jsonEncode(normalisasiDataset);
      Database db = await database.db;
      await db.transaction((txn) async {
        await txn.delete(TBLNORTESTING);
        await txn.insert(
          TBLNORTESTING,
          {
            'data_testing': jsonString,
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );

        CustomSnackBar.showToast(context, "Proses selesai");
        Navigator.pushNamed(context, Routes.TESTINGNOR);
      });
    } else {
      CustomSnackBar.showToast(context, "Data Testing harus lebih dari satu");
    }
  }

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

  Future<void> saveNorEuclideanDistance(BuildContext context) async {
    List<Map<String, dynamic>> fetchedTraining = await readDataNorTraining();
    List<Map<String, dynamic>> fetchedTesting = await readDataNorTesting();

    List<Map<String, dynamic>> training = [];

    for (var entry in fetchedTraining) {
      Map<String, dynamic> newEntry = Map.from(entry);
      newEntry.remove('No');
      newEntry.remove('class');
      training.add(newEntry);
    }

    var key = training.first.keys;
    List<Map<String, dynamic>> distanceList = [];

    int no = 1;
    for (var testSample in fetchedTesting) {
      var distances = fetchedTraining.map((trainSample) {
        return euclideanDistanceCustom(testSample, trainSample, key.toList());
      });

      List<dynamic> list = [];
      for (var element in distances) {
        list.add(element);
      }

      Map<String, dynamic> map = {'uji$no': list};
      distanceList.add(map);
      no++;
    }

    List<Map<String, dynamic>> distanceListNew = [];

    int length = fetchedTraining.length;

    for (int i = 0; i < length; i++) {
      Map<String, dynamic> row = {};

      for (var item in distanceList) {
        item.forEach((key, value) {
          row[key] = value[i];
        });
      }

      distanceListNew.add(row);
    }

    // distanceList.removeWhere((map) => map.containsValue(null));

    // proses save database
    String jsonString = jsonEncode(distanceListNew);
    Database db = await database.db;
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
      Navigator.pushNamed(context, Routes.EUCLIDEAN);
    });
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

  // Future<void> saveDistanceItem(BuildContext context) async {
  //   List<List<num>> training = await dataTraining();
  //   List<num> testing = await dataTesting();

  //   List<num> setData = [];
  //   for (var point in training) {
  //     num distance = euclideanDistance(testing, point.sublist(0, point.length));

  //     setData.add(distance);
  //   }

  //   loadDataListDistanceItem(context, setData);
  // }

  // Future<void> loadDataListDistanceItem(
  //     BuildContext context, List<num> setData) async {
  //   Database db = await database.db;

  //   List<Map<String, dynamic>> fetchedData = await readDataTraining();
  //   if (fetchedData.length == setData.length) {
  //     for (int i = 0; i < fetchedData.length; i++) {
  //       fetchedData[i]['distance'] = setData[i];
  //     }
  //   }

  //   fetchedData.sort((a, b) => a['distance'].compareTo(b['distance']));

  //   String jsonString = jsonEncode(fetchedData);
  //   await db.transaction((txn) async {
  //     await txn.delete(TBEUCLIDIAN);
  //     await txn.insert(
  //       TBEUCLIDIAN,
  //       {
  //         'data_euclidian': jsonString,
  //       },
  //       conflictAlgorithm: ConflictAlgorithm.replace,
  //     );

  //     CustomSnackBar.showToast(context, "Proses selesai");
  //     Navigator.pushNamed(context, Routes.ITEMPREDIKSI);
  //   });

  //! ---------------------------------------------------------------
  //! prediksi lebih dari satu data testing
  //! ---------------------------------------------------------------
}
