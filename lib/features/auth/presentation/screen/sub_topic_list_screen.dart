import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umtc/features/auth/domain/model/BatchModel.dart';
import 'package:umtc/features/auth/domain/model/ChapterModel.dart';
import 'package:umtc/features/auth/domain/model/TopicModel.dart';
import 'package:umtc/features/auth/presentation/controllers/chapter_details_controller.dart';
import 'package:umtc/features/auth/presentation/controllers/chapters_controller.dart';
import 'package:umtc/features/auth/presentation/controllers/study_material_controller.dart';
import 'package:umtc/features/auth/presentation/controllers/sub_topic_controller.dart';
import 'package:umtc/features/auth/presentation/controllers/topic_controller.dart';
import 'package:umtc/features/auth/presentation/screen/chapter_detail_screen.dart';

class SubTopicListScreen extends GetView<SubTopicsController> {
  TopicModel topicModel;
  SubTopicListScreen(this.topicModel, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var controller=Get.put(SubTopicsController(topicModel));

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        leading: IconButton(onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_ios,color: Colors.white,),),
        title: Obx(() {
          if(controller.isSearch.value==true){
            return Container(
              padding: EdgeInsets.symmetric(vertical: 10,horizontal: 4),
              child: TextField(
                style: TextStyle(color: Colors.white),
                // cursorHeight: 30,
                decoration: InputDecoration(
                    iconColor: Colors.white,
                    hintStyle: TextStyle(color: Colors.white),
                    suffixStyle: TextStyle(color: Colors.white),
                    prefixIcon:  Icon(Icons.search,color: Colors.white),
                    suffixIcon: IconButton(onPressed: () {
                      controller.isSearch.value=false;
                    },
                    icon: Icon(Icons.close,color: Colors.white)),

                    border: InputBorder.none,
                    constraints:BoxConstraints(
                      maxHeight: kToolbarHeight-10
                    ) ,

                    isDense: true,
                  hintText: 'Search'
                ),
                onChanged: (value) {
                  controller.search(value);
                },
              ),
            );
          }else{
            return Text('Sub Topic List',style: TextStyle(color: Colors.white),);
          }
        },),
        actions: [
          IconButton(onPressed: () {
            controller.isSearch.value=true;
          }, icon: Icon(Icons.search,color: Colors.white,))
        ],
      ),
      body: Obx(
         () {
          return controller.isLoading.value?Center(child: CircularProgressIndicator(),):
          Container(
            height: MediaQuery.of(context).size.height,
            padding: EdgeInsets.all(20),
            child: Column(
              children: [

                SizedBox(height: 20,),
                Expanded(
                  child: ListView.builder(
                    itemCount: controller.sub_topic_list.value.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: ()async {
                          await Get.delete<ChapterDetailController>();
                          await Get.delete<StudyMaterialController>();
                          Get.to(ChapterDetailScreen(controller.sub_topic_list.value[index]));
                        },
                        child:
                        Card(
                          elevation: 5.0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15.0),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(15.0),
                            child: ListTile(
                              contentPadding: EdgeInsets.all(0), // Remove default ListTile padding
                              leading: Image.asset(
                                'assests/images/logo_splash.png',
                                width: MediaQuery.of(context).size.width * 0.12,
                                fit: BoxFit.fill,
                              ),
                              title: Text(
                                '${controller.sub_topic_list.value[index].sub_topic_name}',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.0,
                                  color: Colors.blue, // Set your preferred text color
                                ),
                              ),
                            ),
                          ),
                        )

                      );
                    },
                  ),
                )
              ],
            ),
          );
        }
      ),
    );
  }
}
