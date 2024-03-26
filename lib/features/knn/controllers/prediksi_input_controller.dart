import 'dart:convert';
import 'dart:math';
import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/routes/app_pages.dart';
import 'package:algoritma_knn/shared/snackbar.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:sqflite/sqflite.dart';

class PrediksiInputController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  // List<num> testingSeet = [];
  Rx<num> hasilPrediksi = Rx<num>(0);
  RxString hasilPrediksiLabel = ''.obs;
  // RxString komposisi = ''.obs;

  final jumlahKContoller = TextEditingController();

  @override
  void onInit() {
    jumlahKContoller.text = '3';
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
    final List<Map<String, dynamic>> maps = await db.query(TBTRAINING);

    if (maps.isNotEmpty) {
      String json = maps.first['data_training'];
      List<dynamic> dataList = jsonDecode(json);
      return List<Map<String, dynamic>>.from(dataList);
    }

    return [];
  }

  Future<List<Map<String, dynamic>>> readDataTesting() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBTESTING);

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
    List<num> testing = await dataTesting();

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
      await txn.delete(TBEUCLIDIAN);
      await txn.insert(
        TBEUCLIDIAN,
        {
          'data_euclidian': jsonString,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      CustomSnackBar.showToast(context, "Proses selesai");
      Navigator.pushNamed(context, Routes.PREDIKSIOUTPUT);
    });
  }

  //! ---------------------------------------------------------------
  //! prediksi lebih dari satu data testing
  //! ---------------------------------------------------------------
  // Future<void> saveDistanceMultiple(BuildContext context) async {
  //   List<List<num>> training = await dataTraining();
  //   final kom = komposisi.value.split(':');
  //   double komA = int.parse(kom[0]) / 100;
  //   // double komB = int.parse(kom[1]) / 100;

  //   int jumlahDataTraining = (training.length * komA).ceil();
  //   // int jumlahDataTesting = (training.length * komB).ceil();

  //   // Mengambil elemen teratas dari array
  //   List<List<num>> dTraining = training.take(jumlahDataTraining).toList();
  //   List<List<num>> dTesting = training.sublist(dTraining.length);

  //   List<Map<String, dynamic>> fetchedData = await readDataTraining();
  //   print(fetchedData);
  //   for (var testData in dTesting) {
  //     var neighbors = findKNearestNeighbors(dTraining, testData);
  //     // var prediction = determineLabel(neighbors);
  //     // print(dTraining);
  //     // print('Data testing $testData diprediksi sebagai label $prediction');
  //   }
  //   // print(dTraining);
  //   CustomSnackBar.showToast(context, "Proses selesai");
  //   // Navigator.pushNamed(context, Routes.PREDIKSIMULTIPLEOUTPUT);
  // }

  // String determineLabel(List<Map<String, dynamic>> neighbors) {
  //   var labelCounts = <String, int>{};
  //   for (var neighbor in neighbors) {
  //     final label = neighbor['label'] as String;
  //     labelCounts[label] = (labelCounts[label] ?? 0) + 1;
  //   }

  //   // Menentukan label dengan jumlah terbanyak di antara tetangga
  //   var maxCount = 0;
  //   String? maxLabel;
  //   labelCounts.forEach((label, count) {
  //     if (count > maxCount) {
  //       maxCount = count;
  //       maxLabel = label;
  //     }
  //   });
  //   return maxLabel!;
  // }

  // List<Set<num>> findKNearestNeighbors(
  //     List<List<num>> trainingData, List<num> testData) {
  //   // Menghitung jarak Euclidean dan menambahkannya ke setiap item data pelatihan
  //   final distances = trainingData.map((data) {
  //     final distance = euclideanDistance(data, testData);
  //     return {...data, distance};
  //   }).toList();

  //   // Mengurutkan berdasarkan jarak dan mengambil k tetangga terdekat
  //   // distances.sort((a, b) => a.compareTo(b));

  //   return distances.toList();
  // }
}
