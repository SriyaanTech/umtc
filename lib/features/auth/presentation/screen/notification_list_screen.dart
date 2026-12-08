import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umtc/features/auth/presentation/controllers/notification_controller.dart';

class NotificationListScreen extends GetView<NotificationController> {
   NotificationListScreen({Key? key}) : super(key: key);
  var controller=Get.put(NotificationController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        title: Text('Notification',style: TextStyle(color: Colors.white),),
      ),
      body: Obx(
          () {
            return controller.isLoading.value?Center(child: CircularProgressIndicator(),):
            ListView.builder(
              itemCount: controller.notification_list.value.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                  },
                  child: Card(
                    margin: EdgeInsets.all(10),
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 10,horizontal: 15),
                      child:  Column(
                        children: [
                          Text('${controller.notification_list.value[index].title}',style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16
                          ),),
                          SizedBox(height: 10,),
                          Divider(height: 1,
                          indent: 1),
                          SizedBox(height: 10,),
                          Text('${controller.notification_list.value[index].text}',style: TextStyle(
                              // fontWeight: FontWeight.bold,
                              fontSize: 14
                          ),),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
      ),
    );
  }
}
