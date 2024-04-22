class ModelAtribut {
  String? atribut;
  String? subset;
  List<double>? probAtribut = [];

  ModelAtribut({
    this.atribut,
    this.subset,
    this.probAtribut,
  });

  Map<String, dynamic> toMap() => {
        'atribut': atribut,
        'subset': subset,
        'probAtribut': probAtribut,
      };

  ModelAtribut.fromJson(Map<String, dynamic> json) {
    atribut = json['atribut'];
    subset = json['subset'];
    probAtribut = json['probAtribut'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['atribut'] = atribut;
    data['subset'] = subset;
    data['probAtribut'] = probAtribut;
    return data;
  }

  static List<ModelAtribut> toJsonList(List? data) {
    if (data == null || data.isEmpty) return [];
    return data.map((e) => ModelAtribut.fromJson(e)).toList();
  }
}
