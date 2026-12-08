import 'BaseModel.dart';

class BatchModel extends BaseModel{

  int? course_id;
  String? course_name;
  String? add_date;


  BatchModel({this.course_id, this.course_name, this.add_date});

  factory BatchModel.fromJson(Map<String,dynamic> json) {
  return BatchModel(
    course_id: int.parse(json['course_id'].toString()),
    course_name: json['course_name'].toString(),
    add_date: json['add_date'].toString(),
  );
  }

}