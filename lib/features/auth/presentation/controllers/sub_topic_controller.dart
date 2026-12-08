import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:umtc/common/utils/SessionManager.dart';
import 'package:umtc/common/utils/log_utils.dart';
import 'package:umtc/features/auth/data/datasource/AuthDataSource.dart';
import 'package:umtc/features/auth/domain/model/BatchModel.dart';
import 'package:umtc/features/auth/domain/model/SubTopicModel.dart';
import 'package:umtc/features/auth/domain/model/TopicModel.dart';
import 'package:umtc/features/auth/domain/repositories/auth_repository.dart';
import 'package:umtc/features/auth/presentation/screen/batches_tab.dart';
import 'package:umtc/injector.dart';

import '../../domain/model/ChapterModel.dart';

class SubTopicsController extends GetxController{
  AuthRepository repo=getIt();
  var isLoading=false.obs;
  RxList<SubTopicModel> sub_topic_list=<SubTopicModel>[
  ].obs;

  TopicModel topicModel;

  List<SubTopicModel> sub_topic_list_main=[];
  var isSearch=false.obs;

  SubTopicsController(this.topicModel);
  @override
  void onInit() {
    getData("getsubtopiclist");

    super.onInit();
  }

  void getData(String method)async{
    try {
      isLoading.value = true;
      String _message = '';
      SessionManager sessionManager=getIt();
      Map<String?,String?>? user_map=await sessionManager.getUserDetails();
      Map<String,String> raw_data={"method": method,"topic_id":topicModel.topic_id.toString(),"user_id":user_map!['${SessionManager.KEY_USER_ID}']!};
      var _body =null;
      print('raw_data:$raw_data');
      var res = await repo.getSubTopic(_body,raw_data);
      // bool status = res['d']['bStatus'];
      // String message = res['d']['cError'];
      if (res['status'] == API_STATUS.SUCCESS) {
        if(res['data']['error_code']==1) {
          try {
            List list=res['data']['data']as List;
            List<SubTopicModel> _list=[];
            for(int i=0;i<list.length;i++){
              SubTopicModel model=SubTopicModel.fromJson(list[i]);
              _list.add(model);
            }

            sub_topic_list.value = _list;
            sub_topic_list_main = _list;
          }catch(ex){
            print('Error in Sub Topic List : $ex');
          }
        }
        else{
          Get.showSnackbar(GetSnackBar(title: "Info",
            message: '${res['data']['msg']}', duration: Duration(seconds: 3),));
        }
      } else {
        print(res['message']);
        _message = res['message'];
        // Get.to();
        Get.showSnackbar(GetSnackBar(title: "Message",
          message: '_message',
          duration: Duration(seconds: 2),));
      }
      Map<String, dynamic> res_map = {
        'message': _message,
        'data': ''
      };

      isLoading.value = false;
    }catch(e){
      Log_Utils.prinLog(e);
      isLoading.value = false;
    }
  }
  void search(String value) {
    if(value==''){
      sub_topic_list.value=(sub_topic_list_main);
    }else{
      List<SubTopicModel> new_list=[];
      for(int i=0;i<sub_topic_list_main.length;i++){
        if(sub_topic_list_main[i].sub_topic_name!.toLowerCase().contains(value.toLowerCase())){
          new_list.add(sub_topic_list_main[i]);
        }
      }
      sub_topic_list.value=new_list;
    }
  }

}