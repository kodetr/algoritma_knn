import 'dart:convert';
import 'package:algoritma_knn/algoritma/kmeans/modul/k_means_cluster_base.dart';
import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/routes/app_pages.dart';
import 'package:algoritma_knn/shared/snackbar.dart';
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
    // komposisi.value = 'Tidak Ada';
    super.onInit();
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

  //! ---------------------------------------------------------------
  //! KMEANS
  //! ---------------------------------------------------------------

  Future<void> saveLoadKmeans(BuildContext context) async {
    List<List<dynamic>> result = [];
    List<Map<String, dynamic>> data = await readData();

    for (var item in data) {
      List<dynamic> coordinates = [];
      item.forEach((key, value) {
        coordinates.add(value);
      });
      result.add(coordinates);
    }

    List<Instance> instances = [];

    int i = 0;
    for (var element in result) {
      print(element);
      final location = element
          .sublist(0, element.length)
          .map((dynamic x) => num.parse(x.toString()))
          .toList();
      instances.add(Instance(location: location, id: (i + 1).toString()));
      i++;
    }

    List<Cluster> clusters =
        initialClusters(int.parse(jumlahKContoller.text), instances, seed: 0);
    // Run the algorithm.
    // var info = kMeans(clusters: clusters, instances: instances);
    // print(info);

    List<String> dataCluster = [];
    // print(clusters);
    for (var cluster in clusters) {
      for (var iris in cluster.instances) {
        // print("${iris.location}");
        dataCluster.add(
            "${iris.id},${int.parse(cluster.id.substring(8, 9))},${iris.location}");

        // print(
        //     "${iris.id},${int.parse(cluster.id.substring(8, 9))},${iris.location}");
      }
    }

    List<List<dynamic>> resultProses = [];
    for (String item in dataCluster) {
      List<dynamic> parts = processItem(item);
      resultProses.add(parts);
    }

    resultProses.sort(
      (a, b) {
        return a[0].compareTo(b[0]);
      },
    );

    // for (var item in result) {
    //   print(item);
    // }
    // print(resultProses);

    // simpan data DB
    String jsonString = jsonEncode(resultProses);
    Database db = await database.db;
    await db.transaction((txn) async {
      await txn.delete(TBLDATAKMEANSPROCESSING);
      await txn.insert(
        TBLDATAKMEANSPROCESSING,
        {
          'data_label': jsonString,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      CustomSnackBar.showToast(context, "Proses selesai");
      Navigator.pushNamed(context, Routes.TABELKMEANS);
    });
  }

  List<dynamic> processItem(String item) {
    item =
        item.replaceAll("[", "").replaceAll("]", ""); // Menghapus kurung siku
    List<String> parts = item.split(","); // Memisahkan berdasarkan koma
    List<dynamic> processedData = [];
    for (int i = 0; i < parts.length; i++) {
      if (i == 0 || i == 1) {
        processedData.add(int.parse(
            parts[i])); // Menambahkan elemen pertama dan kedua sebagai integer
      } else {
        processedData.add(double.parse(parts[
            i])); // Menambahkan elemen ketiga dan seterusnya sebagai double
      }
    }
    return processedData;
  }
}
