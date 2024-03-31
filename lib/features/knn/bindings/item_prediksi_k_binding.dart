import 'package:algoritma_knn/features/knn/controllers/item_prediksi_k_controller.dart';
import 'package:get/instance_manager.dart';

class ItemPrediksiKBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ItemPrediksiKController>(
      () => ItemPrediksiKController(),
    );
  }
}
