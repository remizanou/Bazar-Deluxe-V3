
class ObjectModel {
  final String id;
  final String name;

  ObjectModel({required this.id, required this.name});

  toJson(){
    return {
      "id" : id,
      "name" : name,
    };
  }

  factory ObjectModel.fromJson(Map<String, dynamic> json){
    return ObjectModel(
      id: json["id"].toString(),
      name: json["name"].toString(),
    );
  }


  static EmptyObject(){
    return ObjectModel(
      id: "",
      name: "",
    );
  }
}