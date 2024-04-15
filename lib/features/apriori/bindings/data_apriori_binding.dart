import 'package:algoritma_knn/features/apriori/controllers/data_apriori_controller.dart';
import 'package:get/instance_manager.dart';

class DataAprioriBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DataAprioriController>(
      () => DataAprioriController(),
    );
  }
}
