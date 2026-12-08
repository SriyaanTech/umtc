import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umtc/common/utils/log_utils.dart';
import 'package:umtc/features/auth/domain/model/ChapterModel.dart';
import 'package:umtc/features/auth/domain/model/SubTopicModel.dart';
import 'package:umtc/features/auth/presentation/controllers/chapter_details_controller.dart';
import 'package:umtc/features/auth/presentation/controllers/study_material_controller.dart';
import 'package:umtc/features/auth/presentation/screen/study_material_page.dart';
import 'package:umtc/features/auth/presentation/screen/video_page.dart';

class ChapterDetailScreen extends GetView<ChapterDetailController> {
  // const ChapterDetailScreen({Key? key}) : super(key: key);
  SubTopicModel subTopicModel;
  ChapterDetailScreen(this.subTopicModel);
  var controller=Get.put(ChapterDetailController());

  @override
  Widget build(BuildContext context) {
    Get.put(StudyMaterialController(subTopicModel));

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_ios,color: Colors.white,),),
        title: Text('Chapter Detail',style: TextStyle(color: Colors.white),),
      ),
      body:
        Column(
          children: [
            TabBar(
              onTap: (value) {

              },
              indicatorSize: TabBarIndicatorSize.tab,
              // indicatorColor: Colors.red,
              controller: controller.tabController,
              tabs: [
                Tab(text: 'STUDY MATERIAL', ),
                Tab(text: 'VIDEO',),
              ],
            ),
            Expanded(
              child: TabBarView(
                  controller: controller.tabController,
                  children: [
                    StudyMaterialPage(subTopicModel),
                    VideoPage()
                  ]),
            ),
          ],
        ),
    );
  }
}
