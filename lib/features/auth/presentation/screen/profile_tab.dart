import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:umtc/common/utils/SessionManager.dart';
import 'package:umtc/features/auth/presentation/controllers/profile_tab_controller.dart';
import 'package:umtc/features/auth/presentation/screen/MyBatchPage.dart';
import 'package:umtc/features/auth/presentation/screen/profile_page.dart';
import 'package:umtc/injector.dart';

import '../../../../common/theme/theme.dart';

class ProfileTab extends GetView<ProfileTabController> {
  var controller=Get.put(ProfileTabController());
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Obx(
        () {
          return controller.isLoading==true?CircularProgressIndicator():
          getDetails(context);
          // Column(
          //   children: [
          //     TabBar(
          //       indicatorSize: TabBarIndicatorSize.tab,
          //       // indicatorColor: Colors.red,
          //       controller: controller.tabController,
          //       tabs: [
          //         Tab(text: 'Info', ),
          //         Tab(text: 'Batch',),
          //       ],
          //     ),
          //     Expanded(
          //       child: TabBarView(
          //           controller: controller.tabController,
          //           children: [
          //         ProfilePage(),
          //         MyBatchPage()
          //       ]),
          //     ),
          //   ],
          // );
        }
      ),

    );
  }

  Widget getDetails(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfoRow(Icons.person, '${controller.username.value}',context),
          _buildInfoRow(Icons.phone, '${controller.mobile.value}',context),
          _buildInfoRow(Icons.email, '${controller.email.value}',context),
          _buildInfoRow(Icons.date_range, 'Course Duration\n${controller.course_duration.value}',context),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text,BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, size: 30.0,color: isLightTheme(context)?Colors.black54:Colors.white,),
          SizedBox(width: 16.0),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 18.0,
                color: isLightTheme(context)?Colors.black:Colors.white,),
            ),
          ),
        ],
      ),
    );
  }
}
