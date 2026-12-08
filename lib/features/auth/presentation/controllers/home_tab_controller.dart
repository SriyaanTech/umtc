import 'dart:convert';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:umtc/common/utils/SessionManager.dart';
import 'package:umtc/common/utils/log_utils.dart';
import 'package:umtc/features/auth/data/datasource/AuthDataSource.dart';
import 'package:umtc/features/auth/domain/repositories/auth_repository.dart';
import 'package:umtc/features/auth/presentation/screen/home_screen.dart';
import 'package:umtc/injector.dart';

class HomeTabController extends GetxController{
  var isLoading=false.obs;
  var isLoadingOffer=false.obs;
  var list=[].obs;
  var list_offer=[].obs;
  SessionManager sessionManager=getIt<SessionManager>();
  AuthRepository repo=getIt<AuthRepository>();

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getBanners("festival");
    getOfferBanners("offer");
  }

  void getBanners(String bannerType)async{
    try {
      isLoading.value = true;
      String _message = '';
      Map<String,String> raw_data={"bannerType": bannerType,"method":"festival_banner"};
      var _body =null;
      var res = await repo.GetBanner(_body,raw_data);
      // bool status = res['d']['bStatus'];
      // String message = res['d']['cError'];
      if (res['status'] == API_STATUS.SUCCESS) {
        if(res['data']['error_code']==1) {
          try {
            list.value = (res['data']['data'] as List);
          }catch(ex){
            print('Error in Home TAb Banners : $ex');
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
  void getOfferBanners(String bannerType)async{
    try {
      isLoadingOffer.value = true;
      String _message = '';
      Map<String,String> raw_data={"bannerType": bannerType,"method":"offer_banner"};
      var _body =null;
      var res = await repo.GetBanner(_body,raw_data);
      // bool status = res['d']['bStatus'];
      // String message = res['d']['cError'];
      if (res['status'] == API_STATUS.SUCCESS) {
        if(res['data']['error_code']==1) {
          try {
            list_offer.value = (res['data']['data'] as List);
          }catch(ex){
            print('Error in Home TAb Banners : $ex');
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

      isLoadingOffer.value = false;
    }catch(e){
      Log_Utils.prinLog(e);
      isLoadingOffer.value = false;
    }
  }
}