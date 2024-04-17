import 'dart:collection';
import 'dart:io';

import 'package:algoritma_knn/algoritma/apriori/Utilitaire.dart';
import 'package:algoritma_knn/algoritma/apriori/algorithm_apriori.dart';
import 'package:algoritma_knn/algoritma/apriori/association.dart';

void main(List<String> arguments) {
  int choice;
  var supMin = 5;
  var confMin = 50;
  List<HashSet<String>> tabFinal;

  int rep;
  print(
      '\n****************Selamat datang di Grup Aturan Asosiasi Tp301 24 **************');
  print("\n PILIHAN ALGORITMA                       ");
  print('\n******** 1 Apriori    *********  ');
  print('******** 2 AprioriTid  ********* \n ');

  do {
    print('// Silakan tentukan pilihan 1 = Apriori dan 2 = AprioriTid// \t  ');
    choice = int.parse(stdin.readLineSync()!);
  } while (choice != 1 && choice != 2);

  print('\n    ***Masuk ke Suport untuk mengekstrak Kumpulan Item Sering');
  supMin = int.parse(stdin.readLineSync()!);
  print("\n  ***Masukkan Confidance untuk menghasilkan aturan asosiasi ");
  confMin = int.parse(stdin.readLineSync()!);

  var tabTransaction = Utilitaire.extractData('apriori.xlsx');
  var tabItem = Utilitaire.extractItem(tabTransaction);
  switch (choice) {
    case 1:
      print('\n******** 1 Apriori *********  ');
      print('\nAlgoritma Apriori untuk mencari frequent itemset');
      var algo = AlgorithmApriori(supMin);
      tabFinal = algo.findLk(
          tabTransaction, [], algo.generateL1(tabTransaction, tabItem), 1);
      print(
          '************************************************l\'kumpulan item yang sering diset adalah**************************************\n');
      for (var itemSet in tabFinal) {
        print('$itemSet \n');
      }
      break;
    default:
      print('  \n******* 2 AprioriTid    *********  ');
      print('\n Algoritma AprioriTid untuk menemukan frequent itemset');
      var algo = AlgorithmApriori(supMin);
      tabFinal = algo.findLk(
          tabTransaction, [], algo.generateL1(tabTransaction, tabItem), 1);
      print(
          '************************************************l\'kumpulan item yang sering diset adalah**************************************\n');
      for (var itemSet in tabFinal) {
        print('$itemSet \n');
      }
      print(
          'Apakah Anda ingin terus mengevaluasi algoritma Apriori dan pembuatan aturan adosiasi??? 1 = ya dan 0 = tidak');
      rep = int.parse(stdin.readLineSync()!);

      break;
  }

  rep = 1;
  do {
    print(
        '****apakah Anda ingin menampilkan asosiasi? (ya = 1 tidak = 0)****                    ');
    rep = int.parse(stdin.readLineSync()!);
  } while (rep != 1 && rep != 0);

  if (rep == 1) {
    var association = Association(confMin);
    association.generateAssociationRule(tabTransaction, tabFinal);
    print(
        '************************************************aturan yang dihasilkan adalah: *******************************************\n');
    for (var i = 0; i < association.tabRule.length; i++) {
      print('${association.tabRule[i]} \n');
    }
  }
}
