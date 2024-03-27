import 'package:algoritma_knn/features/knn/item_prediksi_page_view.dart';
import 'package:get/instance_manager.dart';

class ItemPrediksiBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ItemPrediksiPage>(() => const ItemPrediksiPage());
  }
}
