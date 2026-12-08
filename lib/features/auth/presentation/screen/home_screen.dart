import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:umtc/common/theme/colors.dart';
import 'package:umtc/features/auth/presentation/controllers/home_controller.dart';
import 'package:umtc/features/auth/presentation/screen/notification_list_screen.dart';

class HomeScreen extends GetView<HomeController> {
  var controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        toolbarHeight: kToolbarHeight + 20,
        leading: Padding(
            padding: EdgeInsets.all(5),
            child: Image.asset('assests/images/menu.png',)),
        title: Text('UMTC',style: TextStyle(color: Colors.white),),
        actions: [

          IconButton(onPressed: () {
            controller.logout();
          }, icon: Icon(Icons.logout,color: Colors.white,)),
          SizedBox(
            height: kToolbarHeight,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  child: IconButton(
                      onPressed: () {
                        Get.to(NotificationListScreen());
                      },
                      icon: ImageIcon(
                        AssetImage('assests/images/notifications.png'),
                        color: Colors.white,
                        size: kToolbarHeight ,
                      )),
                ),
                Positioned(
                  height:  30,
                  right: 10,

                  // width: 30,
                  child: CircleAvatar(
                    backgroundColor: Colors.red.shade400,
                    radius: 15,
                    child: Text(
                      '1',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Obx(() {
        return controller.list_pages.value[controller.current_page.value];
      }),
      bottomNavigationBar: Obx(() {
        return BottomNavigationBar(
          // selectedItemColor: kPrimary,
          // unselectedItemColor: Colors.grey,
          currentIndex: controller.current_page.value,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.menu_book_outlined), label: 'Courses'),
            BottomNavigationBarItem(
                icon: Icon(Icons.account_circle_outlined), label: 'Profile'),
          ],
          onTap: (value) {
            controller.current_page.value = value;
          },
        );
      }),
    );
  }
}
