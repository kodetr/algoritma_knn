class ModelClass {
  String? labelClass;
  int? jumlah;
  double? prob_class;

  ModelClass({
    this.labelClass,
    this.jumlah,
    this.prob_class,
  });

  Map<String, dynamic> toMap() => {
        'labelClass': labelClass,
        'jumlah': jumlah,
        'prob_class': prob_class,
      };

  ModelClass.fromJson(Map<String, dynamic> json) {
    labelClass = json['labelClass'];
    jumlah = json['jumlah'];
    prob_class = json['prob_class'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['labelClass'] = labelClass;
    data['jumlah'] = jumlah;
    data['prob_class'] = prob_class;
    return data;
  }

  static List<ModelClass> toJsonList(List? data) {
    if (data == null || data.isEmpty) return [];
    return data.map((e) => ModelClass.fromJson(e)).toList();
  }
}
