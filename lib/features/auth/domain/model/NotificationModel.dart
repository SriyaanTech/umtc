import 'BaseModel.dart';

class NotificationModel extends BaseModel{

  int? noti_id;
  String? title;
  String? text;


  NotificationModel({this.noti_id, this.title, this.text});

  factory NotificationModel.fromJson(Map<String,dynamic> json) {
    return NotificationModel(
      noti_id: int.parse(json['noti_id'].toString()),
      title: json['title'].toString(),
      text: json['text'].toString(),
    );
  }

}