import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umtc/common/utils/SessionManager.dart';
import 'package:umtc/common/utils/log_utils.dart';
import 'package:umtc/injector.dart';

class ProfileTabController extends GetxController  with GetSingleTickerProviderStateMixin{
  late TabController tabController;
  var isLoading=true.obs;
  var username=''.obs;
  var email=''.obs;
  var mobile=''.obs;
  var course_duration=''.obs;
  @override
  void onInit() {

    super.onInit();
    try {
      tabController =
      ( TabController(length: 2, vsync: this));
    }catch(e){
      print('Error in Profile Tab Controller:$e');
    }
    getData();
  }
  void getData()async{
    isLoading.value=true;
    var data=(await getIt<SessionManager>().getUserDetails());
    username.value=data!['${SessionManager.KEY_USER_NAME}']!;
    email.value=data!['${SessionManager.KEY_EMAIL}']!;
    mobile.value=data!['${SessionManager.KEY_MOBILE}']!;
    course_duration.value=data!['${SessionManager.KEY_C_START_DT}']!+" TO "+data!['${SessionManager.KEY_C_END_DT}']!;
    Log_Utils.prinLog("name= $username email=$email mob=$mobile duration=$course_duration");
    isLoading.value=false;

  }

  @override
  void onClose() {
    super.onClose();
    tabController.dispose();
  }


}