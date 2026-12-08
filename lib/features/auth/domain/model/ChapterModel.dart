import 'BaseModel.dart';

class ChapterModel extends BaseModel{

  int? chap_id;
  String? chapter_name;
  String? add_date;


  ChapterModel({this.chap_id, this.chapter_name, this.add_date});

  factory ChapterModel.fromJson(Map<String,dynamic> json) {
  return ChapterModel(
    chap_id: int.parse(json['chap_id'].toString()),
    chapter_name: json['chapter_name'].toString(),
    add_date: json['add_date'].toString(),
  );
  }

}