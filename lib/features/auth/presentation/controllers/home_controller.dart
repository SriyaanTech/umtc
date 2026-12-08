import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umtc/common/utils/SessionManager.dart';
import 'package:umtc/common/utils/log_utils.dart';
import 'package:umtc/features/auth/data/datasource/AuthDataSource.dart';
import 'package:umtc/features/auth/domain/model/BatchModel.dart';
import 'package:umtc/features/auth/domain/repositories/auth_repository.dart';
import 'package:umtc/features/auth/presentation/screen/batches_tab.dart';
import 'package:umtc/features/auth/presentation/screen/home_tab.dart';
import 'package:umtc/features/auth/presentation/screen/login_screen.dart';
import 'package:umtc/features/auth/presentation/screen/profile_tab.dart';
import 'package:umtc/injector.dart';

class HomeController extends GetxController {
  AuthRepository repo = getIt();
  var list_pages = <Widget>[HomeTab(), BatchesTab(), ProfileTab()].obs;
  var current_page = 0.obs;

  @override
  void onInit() {
    //updateFCM("update_fcm_on_login", "fcm_id");
    super.onInit();
  }

  void updateFCM(String method, String fcm_id) async {
    try {
      String _message = '';
      SessionManager sessionManager = getIt();
      Map<String?, String?>? user_map = await sessionManager.getUserDetails();
      Map<String, String> raw_data = {
        "method": method,
        "fcm_id": fcm_id,
        "user_id": user_map!['${SessionManager.KEY_USER_ID}']!
      };
      var _body = null;
      //print('raw_data:$raw_data');
      var res = await repo.GetFcm(_body, raw_data);
      // bool status = res['d']['bStatus'];
      // String message = res['d']['cError'];
      if (res['status'] == API_STATUS.SUCCESS) {
        if (res['data']['error_code'] == 1) {
          try {
            var res_obj = res['data']['data'];
            String fcm_id = res_obj['fcm_id'];
          } catch (ex) {
            //print('Error in FCM Update List : $ex');
          }
        } else {
          // Get.showSnackbar(GetSnackBar(
          //   title: "Info",
          //   message: '${res['data']['msg']}',
          //   duration: Duration(seconds: 3),
          // ));
        }
      } else {
        //print(res['message']);
        _message = res['message'];
        // Get.to();
        Get.showSnackbar(GetSnackBar(
          title: "Message",
          message: '_message',
          duration: Duration(seconds: 2),
        ));
      }
      Map<String, dynamic> res_map = {'message': _message, 'data': ''};
    } catch (e) {
      Log_Utils.prinLog(e);
    }
  }

  void logout() {
    Get.defaultDialog(

      title: "Alert",
      content: Text("Do you want to logout?"),
      cancel: OutlinedButton(
        onPressed: () {
          SessionManager sessionManager = getIt();
          sessionManager.logout();
          Get.back();
          Get.to(LoginScreen());
        }, child:  Text("OK"),
      ),
      confirm: OutlinedButton(
        onPressed: () {

          Get.back();

        },
        child: Text("Cancel"),
      ),
    );
  }
}
