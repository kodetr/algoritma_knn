import 'package:algoritma_knn/features/apriori/bindings/data_apriori_binding.dart';
import 'package:algoritma_knn/features/apriori/bindings/frekuensi_apriori_binding.dart';
import 'package:algoritma_knn/features/apriori/bindings/scaning_apriori_binding.dart';
import 'package:algoritma_knn/features/apriori/bindings/tabel_rules_scaning_apriori_binding.dart';
import 'package:algoritma_knn/features/apriori/bindings/tabel_scaning_apriori_binding.dart';
import 'package:algoritma_knn/features/apriori/bindings/tabel_suport_confidence_scaning_apriori_bindin.dart';
import 'package:algoritma_knn/features/apriori/bindings/tabular_apriori_binding.dart';
import 'package:algoritma_knn/features/apriori/data_apriori_page_view.dart';
import 'package:algoritma_knn/features/apriori/frekuensi_apriori_page_view.dart';
import 'package:algoritma_knn/features/apriori/scaning_apriori_page_view.dart';
import 'package:algoritma_knn/features/apriori/tabel_rules_apriori_page_view.dart';
import 'package:algoritma_knn/features/apriori/tabel_scaning_apriori_page_view.dart';
import 'package:algoritma_knn/features/apriori/tabel_support_confidence_apriori_page_view.dart';
import 'package:algoritma_knn/features/apriori/tabular_apriori_page_view.dart';
import 'package:algoritma_knn/features/kmeans/bindings/data_binding.dart';
import 'package:algoritma_knn/features/kmeans/bindings/processing_kmeans_binding.dart';
import 'package:algoritma_knn/features/kmeans/bindings/tabel_kmeans_binding.dart';
import 'package:algoritma_knn/features/kmeans/data_page_view.dart';
import 'package:algoritma_knn/features/kmeans/processing_kmeans_page_view.dart';
import 'package:algoritma_knn/features/kmeans/tabel_kmeans_page_view.dart';
import 'package:algoritma_knn/features/knn/bindings/confusion_binding.dart';
import 'package:algoritma_knn/features/knn/bindings/euclidean_binding.dart';
import 'package:algoritma_knn/features/knn/bindings/euclidean_nilaik_binding.dart';
import 'package:algoritma_knn/features/knn/bindings/item_prediksi_k_binding.dart';
import 'package:algoritma_knn/features/knn/bindings/prediksi_binding.dart';
import 'package:algoritma_knn/features/knn/bindings/processing_binding.dart';
import 'package:algoritma_knn/features/knn/bindings/item_prediksi_binding.dart';
import 'package:algoritma_knn/features/home/bindings/algortma_binding.dart';
import 'package:algoritma_knn/features/knn/bindings/testing_binding.dart';
import 'package:algoritma_knn/features/knn/bindings/testing_normalisasi_binding.dart';
import 'package:algoritma_knn/features/knn/bindings/training_binding.dart';
import 'package:algoritma_knn/features/knn/bindings/training_normalisasi_binding.dart';
import 'package:algoritma_knn/features/knn/confusion_page_view.dart';
import 'package:algoritma_knn/features/knn/euclidean_nilaik_page_view.dart';
import 'package:algoritma_knn/features/knn/euclidean_page_view.dart';
import 'package:algoritma_knn/features/knn/item_prediksi_k_page_view.dart';
import 'package:algoritma_knn/features/knn/item_prediksi_page_view.dart';
import 'package:algoritma_knn/features/knn/prediksi_page_view.dart';
import 'package:algoritma_knn/features/knn/processing_page_view.dart';
import 'package:algoritma_knn/features/knn/testing_normalisasi_page_view.dart';
import 'package:algoritma_knn/features/knn/testing_page_view.dart';
import 'package:algoritma_knn/features/knn/training_normalisasi_page_view.dart';
import 'package:algoritma_knn/features/knn/training_page_view.dart';
import 'package:algoritma_knn/features/home/algoritma_page_view.dart';
import 'package:algoritma_knn/features/naive_bayes/bindings/item_klasifikasi_naive_bayes_binding.dart';
import 'package:algoritma_knn/features/naive_bayes/bindings/probabilitas_class_binding.dart';
import 'package:algoritma_knn/features/naive_bayes/bindings/training_naive_bayes_binding.dart';
import 'package:algoritma_knn/features/naive_bayes/item_klasifikasi_naive_bayes_page_view.dart';
import 'package:algoritma_knn/features/naive_bayes/probabilitas_class_page_view.dart';
import 'package:algoritma_knn/features/naive_bayes/training_naive_bayes_page_view.dart';
import 'package:algoritma_knn/features/settingdata/atribut_page.dart';
import 'package:algoritma_knn/features/settingdata/class_page.dart';
import 'package:algoritma_knn/features/settingdata/title_input_page.dart';
import 'package:algoritma_knn/features/settingdata/variable_page.dart';
import 'package:algoritma_knn/pages/about_page.dart';
import 'package:algoritma_knn/pages/splash_page.dart';
import 'package:algoritma_knn/pages/webview_page.dart';
import 'package:get/route_manager.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;
  // static const INITIAL = Routes.PROCESSING;

  static final routes = [
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashPage(),
      // binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.ALGORITMA,
      page: () => AlgoritmaPage(),
      binding: AlgoritmaBinding(),
    ),
    GetPage(
        name: _Paths.TRAINING,
        page: () => const TrainingPage(),
        binding: TrainingBinding()),
    GetPage(
        name: _Paths.TRAININGNOR,
        page: () => const TrainingNorPage(),
        binding: TrainingNorBinding()),
    GetPage(
        name: _Paths.TESTING,
        page: () => const TestingPage(),
        binding: TestingBinding()),
    GetPage(
        name: _Paths.TESTINGNOR,
        page: () => const TestingNorPage(),
        binding: TestingNorBinding()),
    GetPage(
        name: _Paths.PROCESSING,
        page: () => ProcessingPage(),
        binding: ProcessingBinding()),
    GetPage(
        name: _Paths.ITEMPREDIKSI,
        page: () => const ItemPrediksiPage(),
        binding: ItemPrediksiBinding()),
    GetPage(
        name: _Paths.ITEMPREDIKSIK,
        page: () => ItemPrediksiKPage(),
        binding: ItemPrediksiKBinding()),
    GetPage(
        name: _Paths.EUCLIDEAN,
        page: () => const EuclideanPage(),
        binding: EuclideanBinding()),
    GetPage(
        name: _Paths.EUCLIDEANNILAIK,
        page: () => const EuclideanNilaiKPage(),
        binding: EuclideanNilaiKBinding()),
    GetPage(
        name: _Paths.PREDIKSI,
        page: () => const PrediksiPage(),
        binding: PrediksiBinding()),
    GetPage(
        name: _Paths.CONFUSION,
        page: () => const ConfusionPage(),
        binding: ConfusionBinding()),
    GetPage(
      name: _Paths.VARIABEL,
      page: () => const VariablePage(),
    ),
    GetPage(
      name: _Paths.ATRIBUT,
      page: () => const AtributPage(),
    ),
    GetPage(
      name: _Paths.TITLEINPUT,
      page: () => const TitleInputPage(),
    ),
    GetPage(
      name: _Paths.CLASS,
      page: () => const ClassPage(),
    ),
    GetPage(
      name: _Paths.TENTANG,
      page: () => const TentangPage(),
    ),
    GetPage(
      name: _Paths.WEBPAGE,
      page: () => const WebViewPage(),
    ),
    GetPage(
      name: _Paths.DATAKMEANS,
      page: () => const DataKmeansPage(),
      binding: DataKmeansBinding(),
    ),
    GetPage(
      name: _Paths.PROCESSINGKMEANS,
      page: () => ProcessingKmeansPage(),
      binding: ProcessingKmeansBinding(),
    ),
    GetPage(
      name: _Paths.TABELKMEANS,
      page: () => const TabelKmeansPage(),
      binding: TabelKmeansBinding(),
    ),
    GetPage(
      name: _Paths.DATAAPRIORI,
      page: () => const DataAprioriPage(),
      binding: DataAprioriBinding(),
    ),
    GetPage(
      name: _Paths.TABULARAPRIORI,
      page: () => const TabularAprioriPage(),
      binding: TabularAprioriBinding(),
    ),
    GetPage(
      name: _Paths.FREKUENSIAPRIORI,
      page: () => const FrekuensiAprioriPage(),
      binding: FrekuensiAprioriBinding(),
    ),
    GetPage(
      name: _Paths.SCANINGAPRIORI,
      page: () => ScaningAprioriPage(),
      binding: ScaningAprioriBinding(),
    ),
    GetPage(
      name: _Paths.TABELSCANINGAPRIORI,
      page: () => TabelScaningAprioriPage(),
      binding: TabelScaningAprioriBinding(),
    ),
    GetPage(
      name: _Paths.TABELSUPPORTCONFIDENCEAPRIORI,
      page: () => TabelSupportConfidenceAprioriPage(),
      binding: TabelSupportConfidenceAprioriBinding(),
    ),
    GetPage(
      name: _Paths.TABELRULSAPRIORI,
      page: () => TabelRulesAprioriPage(),
      binding: TabelRulesAprioriBinding(),
    ),
    GetPage(
      name: _Paths.TRAININGNAIVEBAYES,
      page: () => const TrainingNaiveBayesPage(),
      binding: TrainingNaiveBayesBinding(),
    ),
    GetPage(
      name: _Paths.ITEMKLASIFIKASINAIVEBAYES,
      page: () => ItemKlasifikasiNaiveBayesPage(),
      binding: ItemKlasifikasiNaiveBayesBinding(),
    ),
    GetPage(
      name: _Paths.PROBABILITASCLASS,
      page: () => const ProbabilitasClassPage(),
      binding: ProbabilitasClassBinding(),
    ),
  ];
}
