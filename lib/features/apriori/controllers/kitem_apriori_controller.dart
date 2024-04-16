import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';

class KItemAprioriController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  final jumlahKContoller = TextEditingController();

  @override
  void onInit() {
    jumlahKContoller.text = CacheManager.loadDataKNNJUMLAHK() ?? '1';
    super.onInit();
  }
}
