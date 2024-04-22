import 'package:algoritma_knn/features/naive_bayes/controllers/item_prediksi_naive_bayes_controller.dart';
import 'package:get/instance_manager.dart';

class ItemPrediksiNaiveBayesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ItemPrediksiNaiveBayesController>(
      () => ItemPrediksiNaiveBayesController(),
    );
  }
}
