class Guest {

  final String id;
  final String name;
  final int companions;
  final String checked;

  Guest({
    required this.id,
    required this.name,
    required this.companions,
    required this.checked,
  });

  factory Guest.fromJson(Map<String, dynamic> json) {

    return Guest(
      id: json["id"].toString(),
      name: json["name"].toString(),
      companions: int.parse(json["companions"].toString()),
      checked: json["checked"].toString(),
    );

  }

}