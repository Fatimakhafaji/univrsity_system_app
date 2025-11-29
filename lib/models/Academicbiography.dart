class Academic {
  String? yearName;
  String? stageName;
  String? stateName;

  Academic({this.yearName, this.stageName, this.stateName});

  Academic.fromJson(Map<String, dynamic> json) {
    yearName = json['yearName'];
    stageName = json['stageName'];
    stateName = json['stateName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['yearName'] = this.yearName;
    data['stageName'] = this.stageName;
    data['stateName'] = this.stateName;
    return data;
  }

  static List<Academic> fromJsonList(List<dynamic> jsonList) {
    return jsonList
        .map((json) => Academic.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
