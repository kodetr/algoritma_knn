import 'package:algoritma_knn/features/apriori/controllers/tabular_apriori_controller.dart';
import 'package:get/instance_manager.dart';

class TabularAprioriBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TabularAprioriController>(
      () => TabularAprioriController(),
    );
  }
}
