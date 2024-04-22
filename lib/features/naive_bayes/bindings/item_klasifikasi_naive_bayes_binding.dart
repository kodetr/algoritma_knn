import 'package:algoritma_knn/features/naive_bayes/controllers/item_klasifikasi_naive_bayes_controller.dart';
import 'package:get/instance_manager.dart';

class ItemKlasifikasiNaiveBayesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ItemKlasifikasiNaiveBayesController>(
      () => ItemKlasifikasiNaiveBayesController(),
    );
  }
}
