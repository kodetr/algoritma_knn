part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const SPLASH = _Paths.SPLASH;
  static const VARIABEL = _Paths.VARIABEL;
  static const ATRIBUT = _Paths.ATRIBUT;
  static const CLASS = _Paths.CLASS;
  static const TITLEINPUT = _Paths.TITLEINPUT;
  static const ALGORITMA = _Paths.ALGORITMA;
  static const TRAINING = _Paths.TRAINING;
  static const TRAININGNOR = _Paths.TRAININGNOR;
  static const TESTINGNOR = _Paths.TESTINGNOR;
  static const TESTING = _Paths.TESTING;
  static const PROCESSING = _Paths.PROCESSING;
  static const PREDIKSI = _Paths.PREDIKSI;
  static const CONFUSION = _Paths.CONFUSION;
  static const ITEMPREDIKSI = _Paths.ITEMPREDIKSI;
  static const ITEMPREDIKSIK = _Paths.ITEMPREDIKSIK;
  static const EUCLIDEAN = _Paths.EUCLIDEAN;
  static const EUCLIDEANNILAIK = _Paths.EUCLIDEANNILAIK;
  static const DATAKMEANS = _Paths.DATAKMEANS;
  static const PROCESSINGKMEANS = _Paths.PROCESSINGKMEANS;
  static const KMEANSEUCLIDEAN = _Paths.KMEANSEUCLIDEAN;
  static const TABELKMEANS = _Paths.TABELKMEANS;
  static const DATAAPRIORI = _Paths.DATAAPRIORI;
  static const TABULARAPRIORI = _Paths.TABULARAPRIORI;
  static const FREKUENSIAPRIORI = _Paths.FREKUENSIAPRIORI;
  static const SCANINGAPRIORI = _Paths.SCANINGAPRIORI;
  static const TABELSCANINGAPRIORI = _Paths.TABELSCANINGAPRIORI;
  static const TABELSUPPORTCONFIDENCEAPRIORI =
      _Paths.TABELSUPPORTCONFIDENCEAPRIORI;
  static const TABELRULSAPRIORI = _Paths.TABELRULSAPRIORI;
  static const TRAININGNAIVEBAYES = _Paths.TRAININGNAIVEBAYES;
  static const ITEMKLASIFIKASINAIVEBAYES = _Paths.ITEMKLASIFIKASINAIVEBAYES;
  static const PROBABILITASCLASS = _Paths.PROBABILITASCLASS;

  static const TENTANG = _Paths.TENTANG;
  static const WEBPAGE = _Paths.WEBPAGE;
}

abstract class _Paths {
  _Paths._();
  static const SPLASH = '/splash';
  static const VARIABEL = '/variabel';
  static const ATRIBUT = '/atribut';
  static const CLASS = '/class';
  static const TITLEINPUT = '/title-input';
  static const ALGORITMA = '/algoritma';
  static const TRAINING = '/training';
  static const TRAININGNOR = '/training-normalisasi';
  static const TESTINGNOR = '/testing-normalisasi';
  static const EUCLIDEAN = '/euclidean';
  static const EUCLIDEANNILAIK = '/euclidean-nilaik';
  static const PREDIKSI = '/prediksi';
  static const CONFUSION = '/confusion';
  static const TESTING = '/testing';
  static const PROCESSING = '/processing';
  static const ITEMPREDIKSI = '/item-prediksi';
  static const ITEMPREDIKSIK = '/item-prediksi-k';
  static const DATAKMEANS = '/data-kmeans';
  static const PROCESSINGKMEANS = '/processing-kmeans';
  static const KMEANSEUCLIDEAN = '/euclidean-kmeans';
  static const TABELKMEANS = '/tabel-kmeans';
  static const DATAAPRIORI = '/data-apriori';
  static const TABULARAPRIORI = '/tabular-apriori';
  static const FREKUENSIAPRIORI = '/frekuensi-apriori';
  static const SCANINGAPRIORI = '/scaning-apriori';
  static const TABELSCANINGAPRIORI = '/tabel-scaning-apriori';
  static const TABELSUPPORTCONFIDENCEAPRIORI =
      '/tabel-support-confidence-apriori';
  static const TABELRULSAPRIORI = '/tabel-rules-apriori';
  static const TRAININGNAIVEBAYES = '/training-naive-bayes';
  static const ITEMKLASIFIKASINAIVEBAYES = '/klasifikasi-naive-bayes';
  static const PROBABILITASCLASS = '/probabilitas-class-naive-bayes';

  static const TENTANG = '/tentang';
  static const WEBPAGE = '/web-page';
}
