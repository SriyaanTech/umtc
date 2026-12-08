
part of 'AuthDataSource.dart';

enum API_STATUS{FAILED,SUCCESS,ERROR}
class _AuthDataSource implements AuthDataSource{
  final http.Client client;
  // final CookieJar _cookieJar;

  String? baseUrl;
  _AuthDataSource(this.client,{this.baseUrl}){
    // this.baseUrl=baseUrl;
  }

  void handleError(error){
    if(error is HttpException){
      DialogHelper().showErrorDialog(title: 'error- ${error.message}', description: error.message);
    }
  }

  @override
  Future<Map<String, dynamic>> Login(body,
      [Map<String, String>? formFields])async {
    dynamic data=await postRequest(body,formFields, 'candidatelogin.php');
    // if(data['status']==API_STATUS.SUCCESS){
    //   data['data']=JInitModel.fromJson(data['data']);
    // }
    return data;
  }

  @override
  Future<Map<String, dynamic>> GetBanner(body,[Map<String, String>? formFields])async {
    dynamic data=await postRequest(body,formFields, 'banner.php');
    // if(data['status']==API_STATUS.SUCCESS){
    //   data['data']=JInitModel.fromJson(data['data']);
    // }
    return data;
  }
  @override
  Future<Map<String, dynamic>> GetCourselist(body,[Map<String, String>? formFields])async {
    dynamic data=await postRequest(body,formFields, 'courselist.php');
    // if(data['status']==API_STATUS.SUCCESS){
    //   data['data']=BatchModel.fromJson(data['data']);
    // }
    return data;
  }
  @override
  Future<Map<String, dynamic>> Getchapterlist(body,[Map<String, String>? formFields])async {
    dynamic data=await postRequest(body,formFields, 'getchapterlist.php');
    // if(data['status']==API_STATUS.SUCCESS){
    //   data['data']=BatchModel.fromJson(data['data']);
    // }
    return data;
  }
  @override
  Future<Map<String, dynamic>> GetCoursemateriallist(body,[Map<String, String>? formFields])async {
    dynamic data=await postRequest(body,formFields, 'coursemateriallist.php');
    // if(data['status']==API_STATUS.SUCCESS){
    //   data['data']=BatchModel.fromJson(data['data']);
    // }
    return data;
  }
  @override
  Future<Map<String, dynamic>> GetNotificationlist(body,[Map<String, String>? formFields])async {
    dynamic data=await postRequest(body,formFields, 'notificationlist.php');
    // if(data['status']==API_STATUS.SUCCESS){
    //   data['data']=BatchModel.fromJson(data['data']);
    // }
    return data;
  }
  @override
  Future<Map<String, dynamic>> GetFcm(body,[Map<String, String>? formFields])async {
    dynamic data=await postRequest(body,formFields, 'update_fcm_on_login.php');
    // if(data['status']==API_STATUS.SUCCESS){
    //   data['data']=BatchModel.fromJson(data['data']);
    // }
    return data;
  }
  @override
  Future<Map<String, dynamic>> getTopic(body,[Map<String, String>? formFields])async {
    dynamic data=await postRequest(body,formFields, 'gettopiclist.php');
    // if(data['status']==API_STATUS.SUCCESS){
    //   data['data']=BatchModel.fromJson(data['data']);
    // }
    return data;
  }
  @override
  Future<Map<String, dynamic>> getSubTopic(body,[Map<String, String>? formFields])async {
    dynamic data=await postRequest(body,formFields, 'getsubtopiclist.php');
    // if(data['status']==API_STATUS.SUCCESS){
    //   data['data']=BatchModel.fromJson(data['data']);
    // }
    return data;
  }

  dynamic postRequest(dynamic body,dynamic fields,String end_point)async{
    Map<String, dynamic> map;
    String _message = "";
    API_STATUS api_status;
    Map<String, dynamic> _data = Map();
    try {
      Log_Utils.prinLog("$end_point :RAW DATA : $body");
      Log_Utils.prinLog("$end_point :URL : ${Uri.parse(baseUrl! + end_point)}");

      var response;
      // var request;
      if(fields!=null) {
        http.MultipartRequest  request=http.MultipartRequest('POST', Uri.parse(baseUrl! + end_point));

        request.fields.addAll(fields);
        http.StreamedResponse res=await request.send();
        String res_data=await res.stream.bytesToString();
        Log_Utils.prinLog('${end_point}\nAPI=response: ${res_data}');
        if (res.statusCode == 200) {
          var json_decoded = jsonDecode(res_data);

          _message = "Success";
          _data = json_decoded;
          api_status = API_STATUS.SUCCESS;

        } else {
          // print('Error message = ${res.statusCode}');
          _message = 'Error message = ${res.statusCode}';
          api_status = API_STATUS.FAILED;
        }
      }else {
        if (body == null) {
          response = await client.post(
              Uri.parse(baseUrl! + end_point));
              // .interceptWithAlice(alice);
        }
        else {
          response = await client.post(Uri.parse(baseUrl! + end_point),
              body: body);
              // .interceptWithAlice(alice, body: body);
        }
        Log_Utils.prinLog('${end_point}\nAPI=response: ${response.body}');
        if (response.statusCode == 200) {
          var json_decoded = jsonDecode(response.body);
          // Log_Utils.prinLog("RES: $end_point :: "+json_decoded['d']['bStatus']);
          // bool status = json_decoded['d']['bStatus'];
          // String message = json_decoded['d']['cError'];
          // if (status == true) {

          _message = "Success";
          _data = json_decoded;
          api_status = API_STATUS.SUCCESS;
          // } else {
          //   print(message);
          //   _message = message;
          //   api_status=API_STATUS.ERROR;
          // }
        } else {
         // print('Error message = ${response.statusCode}');
          _message = 'Error message = ${response.statusCode}';
          api_status = API_STATUS.FAILED;
        }
      }
    } catch (e) {
      //print('${end_point} error= $e');
      _message = 'Unable to get data $e';
      api_status=API_STATUS.FAILED;
      handleError(e);
    }

    map = {
      'status': api_status,
      'message': _message,
      'data': _data,
    };
    return map;

  }

}