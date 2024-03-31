import 'package:algoritma_knn/features/knn/controllers/item_prediksi_controller.dart';
import 'package:get/instance_manager.dart';

class ItemPrediksiBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ItemPrediksiController>(() => ItemPrediksiController());
  }
}
