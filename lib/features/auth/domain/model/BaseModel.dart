class BaseModel{
  String? msg;
  int? error_code;

  BaseModel({this.error_code,this.msg});

  factory BaseModel.fromJson(Map<String,dynamic> json){
    return BaseModel(
      error_code: int.parse(json['error_code'].toString()),
      msg: json['msg']
    );
  }
}