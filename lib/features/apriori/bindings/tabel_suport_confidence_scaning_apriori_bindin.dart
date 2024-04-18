import 'package:algoritma_knn/features/apriori/controllers/tabel_support_confidence_apriori_controller.dart';
import 'package:get/instance_manager.dart';

class TabelSupportConfidenceAprioriBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TabelSupportConfidenceAprioriController>(
      () => TabelSupportConfidenceAprioriController(),
    );
  }
}
