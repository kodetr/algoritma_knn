import 'dart:convert';
import 'dart:math';
import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/routes/app_pages.dart';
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
  //? Euclidean Distance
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

  Future<void> saveEuclideanDistance(BuildContext context) async {
    List<Map<String, dynamic>> fetchData = await readData();
    List<Map<String, dynamic>> fetchSentroid = await readSentroid();
    print(fetchData);
    print(fetchSentroid);
    List<Map<String, dynamic>> data = [];

    for (var entry in fetchData) {
      Map<String, dynamic> newEntry = Map.from(entry);
      newEntry.remove('No');
      data.add(newEntry);
    }

    var key = data.first.keys;
    List<Map<String, dynamic>> distanceList = [];

    int no = 1;
    for (var testSample in fetchSentroid) {
      var distances = fetchSentroid.map((trainSample) {
        return euclideanDistanceCustom(testSample, trainSample, key.toList());
      });

      List<dynamic> list = [];
      for (var element in distances) {
        list.add(element);
      }

      Map<String, dynamic> map = {'DC$no': list};
      distanceList.add(map);
      no++;
    }
    // print(distanceList);

    // Navigator.pushNamed(context, Routes.KMEANSEUCLIDEAN);
  }

  // num euclideanDistance(List<num> a, List<num> b) {
  //   num sum = 0;
  //   for (int i = 0; i < a.length; i++) {
  //     sum += pow(a[i] - b[i], 2);
  //   }
  //   return sqrt(sum);
  // }
}
