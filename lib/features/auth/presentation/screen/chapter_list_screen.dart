import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umtc/features/auth/domain/model/BatchModel.dart';
import 'package:umtc/features/auth/presentation/controllers/chapter_details_controller.dart';
import 'package:umtc/features/auth/presentation/controllers/chapters_controller.dart';
import 'package:umtc/features/auth/presentation/controllers/study_material_controller.dart';
import 'package:umtc/features/auth/presentation/controllers/sub_topic_controller.dart';
import 'package:umtc/features/auth/presentation/controllers/topic_controller.dart';
import 'package:umtc/features/auth/presentation/screen/chapter_detail_screen.dart';
import 'package:umtc/features/auth/presentation/screen/topic_list_screen.dart';

class ChapterListScreen extends GetView<ChaptersController> {
  BatchModel batchModel;
   ChapterListScreen(this.batchModel, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var controller=Get.put(ChaptersController(batchModel));

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () => Navigator.pop(context),
        icon: Icon(Icons.arrow_back_ios,color: Colors.white,),),
        titleSpacing: 0,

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
                    // label: Text('Search Here'),
                    // border: OutlineInputBorder(
                    //   borderRadius: BorderRadius.all(Radius.circular(15)),
                    //     borderSide: BorderSide(color: Colors.white)
                    //
                    // ),
                    // enabledBorder: OutlineInputBorder(
                    //     borderRadius: BorderRadius.all(Radius.circular(15)),
                    //     borderSide: BorderSide(color: Colors.white)
                    // ),
                    // focusedBorder: OutlineInputBorder(
                    //     borderRadius: BorderRadius.all(Radius.circular(15)),
                    //     // borderSide: BorderSide(color: Colors.yellow)
                    // ),
                    // disabledBorder: OutlineInputBorder(
                    //     borderRadius: BorderRadius.all(Radius.circular(15)),
                    //     borderSide: BorderSide(color: Colors.white)
                    // ),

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
            return Text('Subject List',style: TextStyle(color: Colors.white));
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
                    itemCount: controller.chapter_list.value.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: ()async {
                          await Get.delete<TopicsController>();
                          await Get.delete<SubTopicsController>();
                          await Get.delete<ChapterDetailController>();
                          await Get.delete<StudyMaterialController>();
                          // Get.to(ChapterDetailScreen(controller.chapter_list.value[index]));
                          Get.to(TopicListScreen(controller.chapter_list.value[index]));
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
                                '${controller.chapter_list.value[index].chapter_name}',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.0,
                                  color: Colors.blue, // Set your preferred text color
                                ),
                              ),
                            ),
                          ),
                        )

                        // Card(
                        //   shape: RoundedRectangleBorder(
                        //     borderRadius: BorderRadius.circular(10.0),
                        //   ),
                        //   child: Padding(
                        //     padding: EdgeInsets.symmetric(vertical: 10,horizontal: 15),
                        //     child: Row(
                        //
                        //       children: [
                        //         Image.asset('assests/images/logo_splash.png',
                        //           width: MediaQuery.of(context).size.width*0.2,
                        //           fit: BoxFit.fill,
                        //         ),
                        //         SizedBox(width: 10,),
                        //         Text('${controller.chapter_list.value[index].chapter_name}',style: TextStyle(
                        //             fontWeight: FontWeight.bold,
                        //             fontSize: 16
                        //         ),),
                        //
                        //       ],
                        //     ),
                        //   ),
                        // ),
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
