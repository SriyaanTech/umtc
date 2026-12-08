import 'BaseModel.dart';

class StudyMaterialModel extends BaseModel{

  int? material_id;
  String? topic_name;
  String? document;
  String? youtube_link;
  String? add_date;


  StudyMaterialModel({this.material_id, this.topic_name, this.document, this.youtube_link, this.add_date});

  factory StudyMaterialModel.fromJson(Map<String,dynamic> json) {
  return StudyMaterialModel(
    material_id: int.parse(json['material_id'].toString()),
    topic_name: json['topic_name'].toString(),
    document: json['document'].toString(),
    youtube_link: json['youtube_link'].toString(),
    add_date: json['add_date'].toString(),
  );
  }

}