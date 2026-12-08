import 'dart:async';

import 'package:get/get.dart';
import 'package:umtc/common/utils/SessionManager.dart';
import 'package:umtc/features/auth/presentation/screen/home_screen.dart';
import 'package:umtc/features/auth/presentation/screen/login_screen.dart';
import 'package:umtc/injector.dart';

class SplashController extends GetxController {
  Timer? timer;
  bool canGoToHome = false;

  @override
  void onInit() {
    checkSession();
    super.onInit();
  }


  void checkSession() async {
    SessionManager sessionManager=getIt();
    Map<String?,String?>? map= await sessionManager.getUserDetails();
    if(map==null || map[SessionManager.KEY_USER_ID]==null){
      canGoToHome=false;
    }else{
      if(map[SessionManager.KEY_USER_ID]!=null || map[SessionManager.KEY_USER_ID]!=''){
        canGoToHome=true;
      }
    }
    timer = Timer(Duration(seconds: 3), () {
      // Get.replace(IntroScreen());
      if (canGoToHome) {
        Get.offAll(HomeScreen(),
            transition: Transition.circularReveal,
            duration: Duration(seconds: 1));
      } else {
        Get.offAll(LoginScreen(),
            transition: Transition.circularReveal,
            duration: Duration(seconds: 1));
      }

    });
    timer?.tick;
  }
}