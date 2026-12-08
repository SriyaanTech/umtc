class TopicModel{
  int? topic_id;
  int? chap_id;
  String? topic_name;
  String? add_date;


  TopicModel({this.topic_id,this.chap_id, this.topic_name, this.add_date});

  factory TopicModel.fromJson(Map<String,dynamic> json) {
    return TopicModel(
      topic_id: int.parse(json['topic_id'].toString()),
      chap_id: int.parse(json['chap_id'].toString()),
      topic_name: json['topic_name'].toString(),
      add_date: json['add_date'].toString(),
    );
  }
}