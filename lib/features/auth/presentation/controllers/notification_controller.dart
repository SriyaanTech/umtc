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
import '../../domain/model/NotificationModel.dart';

class NotificationController extends GetxController{
  AuthRepository repo=getIt();
  var isLoading=false.obs;
  RxList<NotificationModel> notification_list=<NotificationModel>[
  ].obs;



  @override
  void onInit() {
    getData("notificationlist");

    super.onInit();
  }

  void getData(String method)async{
    try {
      isLoading.value = true;
      String _message = '';
      SessionManager sessionManager=getIt();
      Map<String?,String?>? user_map=await sessionManager.getUserDetails();
      Map<String,String> raw_data={"method": method};
      var _body =null;
      print('raw_data:$raw_data');
      var res = await repo.GetNotificationlist(_body,raw_data);
      // bool status = res['d']['bStatus'];
      // String message = res['d']['cError'];
      if (res['status'] == API_STATUS.SUCCESS) {
        if(res['data']['status']==1) {
          try {
            List list=res['data']['data']as List;
            List<NotificationModel> _list=[];
            for(int i=0;i<list.length;i++){
              NotificationModel model=NotificationModel.fromJson(list[i]);
              _list.add(model);
            }

            notification_list.value = _list;
          }catch(ex){
            print('Error in NotificationListApi List : $ex');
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


}