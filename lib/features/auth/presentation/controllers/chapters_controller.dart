import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:umtc/common/utils/SessionManager.dart';
import 'package:umtc/common/utils/log_utils.dart';
import 'package:umtc/features/auth/data/datasource/AuthDataSource.dart';
import 'package:umtc/features/auth/domain/model/BatchModel.dart';
import 'package:umtc/features/auth/domain/repositories/auth_repository.dart';
import 'package:umtc/features/auth/presentation/screen/batches_tab.dart';
import 'package:umtc/injector.dart';

import '../../domain/model/ChapterModel.dart';

class ChaptersController extends GetxController{
  AuthRepository repo=getIt();
  var isLoading=false.obs;
  RxList<ChapterModel> chapter_list=<ChapterModel>[
  ].obs;

  BatchModel batchModel;

  List<ChapterModel> chapter_list_main=[];
  var isSearch=false.obs;

  ChaptersController(this.batchModel);
  @override
  void onInit() {
    getData("getchapterlist");

    super.onInit();
  }

  void getData(String method)async{
    try {
      isLoading.value = true;
      String _message = '';
      SessionManager sessionManager=getIt();
      Map<String?,String?>? user_map=await sessionManager.getUserDetails();
      Map<String,String> raw_data={"method": method,"course_id":batchModel.course_id.toString(),"user_id":user_map!['${SessionManager.KEY_USER_ID}']!};
      var _body =null;
      print('raw_data:$raw_data');
      var res = await repo.Getchapterlist(_body,raw_data);
      // bool status = res['d']['bStatus'];
      // String message = res['d']['cError'];
      if (res['status'] == API_STATUS.SUCCESS) {
        if(res['data']['error_code']==1) {
          try {
            List list=res['data']['data']as List;
            List<ChapterModel> _list=[];
            for(int i=0;i<list.length;i++){
              ChapterModel model=ChapterModel.fromJson(list[i]);
              _list.add(model);
            }

            chapter_list.value = _list;
            chapter_list_main = _list;
          }catch(ex){
            print('Error in Chapter List : $ex');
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
      chapter_list.value=(chapter_list_main);
    }else{
      List<ChapterModel> new_list=[];
      for(int i=0;i<chapter_list_main.length;i++){
        if(chapter_list_main[i].chapter_name!.toLowerCase().contains(value.toLowerCase())){
          new_list.add(chapter_list_main[i]);
        }
      }
      chapter_list.value=new_list;
    }
  }

}