import 'dart:convert';
import 'dart:math';
import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:sqflite/sqflite.dart';

class ProcessingKmeansController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  Rx<num> hasilPrediksi = Rx<num>(0);
  RxString hasilPrediksiLabel = ''.obs;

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

  Future<List<Map<String, dynamic>>> readData() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLDATAKMEANS);

    if (maps.isNotEmpty) {
      String json = maps.first['data_label'];
      List<dynamic> dataList = jsonDecode(json);
      return List<Map<String, dynamic>>.from(dataList);
    }

    return [];
  }

  Future<List<Map<String, dynamic>>> readSentroid() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLSENTROID);

    if (maps.isNotEmpty) {
      String json = maps.first['data_label'];
      List<dynamic> dataList = jsonDecode(json);
      return List<Map<String, dynamic>>.from(dataList);
    }

    return [];
  }

  Future<List<num>> dataCentroid() async {
    List<Map<String, dynamic>> fetchedData = await readSentroid();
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
  //! prediksi satu data centroid
  //! ---------------------------------------------------------------

  num euclideanDistance(List<num> a, List<num> b) {
    num sum = 0;
    for (int i = 0; i < a.length; i++) {
      sum += pow(a[i] - b[i], 2);
    }
    return sqrt(sum);
  }
}
