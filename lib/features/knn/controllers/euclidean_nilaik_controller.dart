import 'dart:convert';

import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:sqflite/sqflite.dart';

class EuclideanNilaiKController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  PlutoGridStateManager? stateManager;

  List<PlutoRow> rows = <PlutoRow>[].obs;
  RxString jsonEuclidean = ''.obs;
  RxString jsonTraining = ''.obs;
  RxString jsonTesting = ''.obs;

  @override
  void onInit() {
    readDataTraining();
    loadEuclidean();
    loadTesting();
    super.onInit();
  }

  // @override
  // void dispose() {
  //   super.dispose();
  // }

  Future<void> readDataTraining() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLTRAINING);

    if (maps.isNotEmpty) {
      jsonTraining.value = maps.first['data_training'];
    }
  }

  Future<List<String>> getDBEuclidean() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> data = await db.query(TBLEUCLIDIAN);

    List<Map<String, dynamic>> decodedData = List<Map<String, dynamic>>.from(
        jsonDecode(data.first['data_euclidian']));

    List<String> keyColum = decodedData.first.keys.toList();
    return keyColum;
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
    if (jsonEuclidean.value.isNotEmpty) {
      List<Map<String, dynamic>> data = [];
      List<dynamic> dataListEuclidean = jsonDecode(jsonEuclidean.value);

      for (var element in dataListEuclidean) {
        data.add(element);
      }

      //? mengambil data class
      List<Map<String, dynamic>> dataListClass =
          List<Map<String, dynamic>>.from(json.decode(jsonTraining.value));

      List<String> dataClasses =
          dataListClass.map((item) => item['class'] as String).toList();

      //? mengambil kolom saja ['uji1','uji2']
      Set<String> uniqueKeys = {};
      for (var map in data) {
        uniqueKeys.addAll(map.keys);
      }

      List<Map<String, dynamic>> dataResultClass = [];

      for (var keys in uniqueKeys) {
        var labeledData = getEuclideanNilaiK(data, keys,
            int.parse(CacheManager.loadDataKNNJUMLAHK()!), dataClasses);
        for (var element in labeledData) {
          Map<String, dynamic> map = {};
          // print(element['class']);
          map.addEntries({MapEntry(keys, element['class'])});
          dataResultClass.add(map);
        }
      }

      // Konversi list
      List<Map<String, dynamic>> result = [];
      for (var item in dataResultClass) {
        var key = item.keys.first;
        var value = item[key];
        var found = false;

        for (var resItem in result) {
          if (!resItem.containsKey(key)) {
            resItem[key] = value;
            found = true;
            break;
          }
        }

        if (!found) {
          result.add({key: value});
        }
      }

      // simpan DB
      prediksi(uniqueKeys, result);

      return result.map((rowData) {
        final cells = rowData.map((key, value) {
          return MapEntry(key, PlutoCell(value: value));
        });
        return PlutoRow(cells: cells);
      }).toList();
    } else {
      return [];
    }
  }

  Future<void> loadEuclidean() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLEUCLIDIAN);
    if (maps.isNotEmpty) {
      jsonEuclidean.value = maps.first['data_euclidian'];
    }
  }

  List<Map<String, dynamic>> getEuclideanNilaiK(
      List<Map<String, dynamic>> data, String key, int k, List<String> labels) {
    // Langkah 1: Dapatkan nilai ke-k terkecil untuk kunci tertentu
    List<double> valuesForKey =
        data.map((item) => item[key] as double).toList();
    valuesForKey.sort();
    double kthSmallestValue =
        valuesForKey[k - 1]; // Mengingat Dart menggunakan indeks berbasis 0

    // Langkah 2: Bandingkan setiap nilai dengan nilai ke-k terkecil dan berikan label dari list label
    return data.asMap().entries.map((entry) {
      int idx = entry.key;
      Map<String, dynamic> item = entry.value;

      double currentValue = item[key];
      // Menetapkan label dari list labels berdasarkan indeks, jika memenuhi kondisi tertentu
      item['class'] = currentValue <= kthSmallestValue && idx < labels.length
          ? labels[idx]
          : '';
      return item;
    }).toList();
  }

  Future<void> loadTesting() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLNORTESTING);
    if (maps.isNotEmpty) {
      jsonTesting.value = maps.first['data_testing'];
    }
  }

  void prediksi(Set<String> uniqueKeys, List<Map<String, dynamic>> result) {
    //! kelas asli testing
    List<dynamic> dataListTesting = jsonDecode(jsonTesting.value);
    List<String> dataClasses =
        dataListTesting.map((item) => item['class'] as String).toList();

    //! menghitung jumlah dari masing-masing class
    Map<String, Map<String, dynamic>> countClass = {};

    for (var item in result) {
      item.forEach((key, value) {
        countClass.putIfAbsent(key, () => classCount());
        if (key.isNotEmpty && value != '') {
          countClass[key]![value] = (countClass[key]![value] ?? 0) + 1;
        }
      });
    }

    int index = 0;
    countClass.forEach((key, value) {
      countClass[key]!['Kelas Actual'] = dataClasses[index];
      // countClass[key]!['Kelas Prediksi'] =
      //     countClass[key]!['Lulus'] > countClass[key]!['Tidak Lulus']
      //         ? 'Lulus'
      //         : 'Tidak Lulus';
      countClass[key]!['Kelas Prediksi'] = kelasPrediksi(value,
          CacheManager.loadDataClass()![0], CacheManager.loadDataClass()![1]);
      index++;
    });

    saveDBPrediksi(countClass);
  }

  String kelasPrediksi(
      Map<String, dynamic> data, String class1, String class2) {
    // Mengambil nilai untuk key1 dan key2 dari data
    int value1 = data[class1] ?? '';
    int value2 = data[class2] ?? '';

    // Membandingkan nilai dan mengembalikan hasil berdasarkan perbandingan
    return value1 > value2 ? class1 : class2;
  }

  Map<String, dynamic> classCount() {
    Map<String, dynamic> map = {};
    for (String classType in CacheManager.loadDataClass()!) {
      map[classType] = 0;
    }
    return map;
  }

  void saveDBPrediksi(Map<String, Map<String, dynamic>> data) async {
    Database db = await database.db;

    List<Map<String, dynamic>> dataList = [];

    int index = 0;
    data.forEach((key, value) {
      Map<String, dynamic> newData = Map.from(value);
      newData["uji"] = index + 1;
      dataList.add(newData);
      index++;
    });

    String jsonString = jsonEncode(dataList);
    await db.transaction((txn) async {
      await txn.delete(TBLPREDIKSI);
      await txn.insert(
        TBLPREDIKSI,
        {
          'data_prediksi': jsonString,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    });
    print('data_prediksi berhasil disimpan');
  }
}
