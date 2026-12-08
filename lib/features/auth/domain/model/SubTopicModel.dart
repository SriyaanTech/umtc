class SubTopicModel{
  int? topic_id;
  int? chapter_id;
  String? sub_topic_name;
  String? add_date;


  SubTopicModel({this.topic_id,this.chapter_id, this.sub_topic_name, this.add_date});

  factory SubTopicModel.fromJson(Map<String,dynamic> json) {
    return SubTopicModel(
      topic_id: int.parse(json['topic_id'].toString()),
      chapter_id: int.parse(json['chapter_id'].toString()),
      sub_topic_name: json['sub_topic_name'].toString(),
      add_date: json['add_date'].toString(),
    );
  }
}