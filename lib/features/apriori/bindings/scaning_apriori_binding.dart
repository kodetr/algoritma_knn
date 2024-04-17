import 'package:algoritma_knn/features/apriori/controllers/scaning_apriori_controller.dart';
import 'package:get/instance_manager.dart';

class ScaningAprioriBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ScaningAprioriController>(
      () => ScaningAprioriController(),
    );
  }
}
