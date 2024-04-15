import 'dart:convert';
import 'dart:js';

import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/shared/snackbar.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:sqflite/sqflite.dart';

class TabularAprioriController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  PlutoGridStateManager? stateManager;

  List<PlutoRow> rows = <PlutoRow>[].obs;
  RxString jsonData = ''.obs;

  @override
  void onInit() {
    loadData();
    super.onInit();
  }

  Future<List<String>> getDBLabel() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> data = await db.query(TBLDATAAPRIORI);

    // Parsing data JSON ke list dinamis
    List<dynamic> transactions = jsonDecode(data.first['data_apriori']);
    Set<String> allItems = {};
    allItems.add(CacheManager.loadDataAtribut()![1]);
    for (var transaction in transactions) {
      allItems.add(transaction[CacheManager.loadDataAtribut()![2]]);
    }

    return allItems.toList();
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
    if (jsonData.value.isNotEmpty) {
      // List<Map<String, dynamic>> data = [];
      List<dynamic> dataList = jsonDecode(jsonData.value);

      Set<String> allCustomers = {};
      Set<String> allItems = {};

      for (var transaction in dataList) {
        allCustomers.add(transaction[CacheManager.loadDataAtribut()![1]]);
        allItems.add(transaction[CacheManager.loadDataAtribut()![2]]);
      }

      // Map untuk menyimpan data itemsets
      Map<String, Map<String, int>> itemsets = {};
      for (var customer in allCustomers) {
        itemsets[customer] = {for (var item in allItems) item: 0};
      }

      // Mengisi data itemsets
      for (var transaction in dataList) {
        itemsets[transaction[CacheManager.loadDataAtribut()![1]]]![
            transaction[CacheManager.loadDataAtribut()![2]]] = 1;
      }

      List<List<dynamic>> dataAll = [];

      for (var customer in allCustomers) {
        String listData =
            "$customer,${allItems.map((item) => itemsets[customer]![item]).join(',')}";

        List<dynamic> row = listData.split(',').map((value) {
          return value;
        }).toList();
        dataAll.add(row);
      }

      List<String> header = [];
      header.addAll(allItems.toList());
      // menambahkan data pelanggan di awal index
      header.insert(0, CacheManager.loadDataAtribut()![1]);

      print(dataAll);
      saveDataTabular(dataAll);

      return dataAll.map((list) {
        Map<String, PlutoCell> cells = {};
        for (int i = 0; i < header.length; i++) {
          cells[header[i]] = PlutoCell(value: list[i]);
        }
        return PlutoRow(cells: cells);
      }).toList();
    } else {
      return [];
    }
  }

  void saveDataTabular(List<List<dynamic>> list) async {
    Database db = await database.db;

    String jsonString = jsonEncode(list);
    await db.transaction((txn) async {
      await txn.delete(TBLTABULAR);
      await txn.insert(
        TBLTABULAR,
        {
          'data_tabular': jsonString,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    });
  }

  Future<void> loadData() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLDATAAPRIORI);
    if (maps.isNotEmpty) {
      jsonData.value = maps.first['data_apriori'];
    }
  }
}
