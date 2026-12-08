import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:umtc/common/utils/SessionManager.dart';
import 'package:umtc/common/utils/log_utils.dart';
import 'package:umtc/features/auth/data/datasource/AuthDataSource.dart';
import 'package:umtc/features/auth/domain/model/BatchModel.dart';
import 'package:umtc/features/auth/domain/model/StudyMaterialModel.dart';
import 'package:umtc/features/auth/domain/model/SubTopicModel.dart';
import 'package:umtc/features/auth/domain/repositories/auth_repository.dart';
import 'package:umtc/features/auth/presentation/screen/batches_tab.dart';
import 'package:umtc/injector.dart';

import '../../domain/model/ChapterModel.dart';

class StudyMaterialController extends GetxController{
  AuthRepository repo=getIt();
  var isLoading=false.obs;
  List<StudyMaterialModel> main_list=[];
  List<StudyMaterialModel> main_list_video=[];
  RxList<StudyMaterialModel> material_list=<StudyMaterialModel>[
  ].obs;
  RxList<StudyMaterialModel> video_list=<StudyMaterialModel>[
  ].obs;

  SubTopicModel subTopicModel;
  StudyMaterialController(this.subTopicModel);
  @override
  void onInit() {
    video_list.value.clear();
    getData("coursemateriallist");

    super.onInit();
  }

  void getData(String method)async{
    try {
      main_list.clear();
      main_list_video.clear();

      video_list.value = [];
      material_list.value = [];
      isLoading.value = true;
      String _message = '';
      SessionManager sessionManager=getIt();
      Map<String?,String?>? user_map=await sessionManager.getUserDetails();
      Map<String,String> raw_data={"method": method,"chapter_id":subTopicModel.chapter_id.toString(),"user_id":user_map!['${SessionManager.KEY_USER_ID}']!};
      var _body =null;
      print('raw_data:$raw_data');
      var res = await repo.GetCoursemateriallist(_body,raw_data);
      // bool status = res['d']['bStatus'];
      // String message = res['d']['cError'];
      if (res['status'] == API_STATUS.SUCCESS) {
        if(res['data']['error_code']==1) {
          try {
            List list=res['data']['data']as List;
            List<StudyMaterialModel> _list=[];
            List<StudyMaterialModel> _list_video=[];
            for(int i=0;i<list.length;i++){
              StudyMaterialModel model=StudyMaterialModel.fromJson(list[i]);
              if(model.youtube_link!=''){
                _list_video.add(model);
              }else{
                _list.add(model);
              }
            }
            main_list.addAll(_list);
            main_list_video.addAll(_list_video);

            video_list.value = _list_video;
            material_list.value = _list;
          }catch(ex){
            print('Error in StudyMaterial List : $ex');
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
      material_list.value=(main_list);
    }else{
      List<StudyMaterialModel> new_list=[];
      for(int i=0;i<main_list.length;i++){
        if(main_list[i].topic_name!.toLowerCase().contains(value.toLowerCase())){
          new_list.add(main_list[i]);
        }
      }
      material_list.value=new_list;
    }
  }
  void searchVideo(String value) {
    if(value==''){
      video_list.value=(main_list_video);
    }else{
      List<StudyMaterialModel> new_list=[];
      for(int i=0;i<main_list_video.length;i++){
        if(main_list_video[i].topic_name!.toLowerCase().contains(value.toLowerCase())){
          new_list.add(main_list_video[i]);
        }
      }
      video_list.value=new_list;
    }
  }

}