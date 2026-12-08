import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChapterDetailController extends GetxController with GetSingleTickerProviderStateMixin{
  late TabController tabController;
  var isLoading=true.obs;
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
    isLoading.value=false;

  }

  @override
  void onClose() {
    super.onClose();
    tabController.dispose();
  }


}