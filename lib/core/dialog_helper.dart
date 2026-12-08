import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DialogHelper{
  void showErrorDialog({required String title,required String description}){
    Get.dialog(Dialog(
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title,
            style: Get.textTheme.headlineMedium
            ),
            Text(description,
            style: Get.textTheme.headlineMedium
            ),
            ElevatedButton(onPressed: (){
              if(Get.isDialogOpen==true){
                Get.back();
              }
            }, child: Text('Okay'))
          ],
        ),
      ),
    ));
  }
}