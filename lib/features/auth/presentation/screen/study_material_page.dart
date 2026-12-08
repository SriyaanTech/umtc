import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:umtc/common/theme/theme.dart';
import 'package:umtc/features/auth/domain/model/ChapterModel.dart';
import 'package:umtc/features/auth/domain/model/SubTopicModel.dart';
import 'package:umtc/features/auth/presentation/controllers/study_material_controller.dart';
import 'package:umtc/features/auth/presentation/screen/document_viewer_screen.dart';

import 'document_view.dart';

class StudyMaterialPage extends GetView<StudyMaterialController> {
  SubTopicModel subTopicModel;
   StudyMaterialPage(this.subTopicModel,{Key? key}) : super(key: key);
   StudyMaterialController controller=Get.find();
  @override
  Widget build(BuildContext context) {

    return Obx(
       () {
        return controller.isLoading.value?Center(child: CircularProgressIndicator(),):
        Container(
          height: MediaQuery.of(context).size.height,
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              TextField(
                style: TextStyle(
                  color: isLightTheme(context)?Colors.black:Colors.white,
                ),
                decoration: InputDecoration(
                    prefixIcon:  Icon(Icons.search),
                    label: Text('Search Here',style: TextStyle(
                      color: isLightTheme(context)?Colors.black:Colors.white,
                    ),),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(35)),
                    ),
                    isDense: true
                ),
                onChanged: (value) {
                  controller.search(value);
                },
              ),
              SizedBox(height: 20,),
              // Align(alignment:Alignment.centerLeft,child: Text('FOLDERS (${controller.material_list.value==null?0:controller.material_list.value.length})')),
              // SizedBox(height: 20,),
              Expanded(
                child: ListView.builder(
                  itemCount: controller.material_list.value.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        // Get.to(DocumentViewer(controller.material_list.value[index].document!));
                        // int no=Random().nextInt(3);
                        // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('type:$no')));
                        //
                        // if(no==0) {
                        //   Get.to(DocumentsViewerPage("https://www.google.com"));
                        //   // Get.to(DocumentViewer("https://www.google.com"));
                        // }else if(no==1){
                        //   //Get.to(DocumentViewer("https://www.tutorialspoint.com/android/android_tutorial.pdf"));
                        //   Get.to(DocumentsViewerPage("https://www.tutorialspoint.com/java/java_tutorial.pdf"));
                        //
                        //
                        // }else{
                          Get.to(DocumentsViewerPage(controller.material_list.value[index].document!));
                          // Get.to(DocumentViewer(controller.material_list.value[index].document!));
                        // }
                      },
                      child: Card(
                        elevation: 5,
                        surfaceTintColor: Colors.blueGrey,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25.0),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 10,horizontal: 25),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('${controller.material_list.value[index].topic_name}',style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: isLightTheme(context)?Colors.black:Colors.white,
                                  fontSize: 16
                              ),),
                              SizedBox(height: 5,),
                              Row(
                                children: [
                                      Image.asset('assests/images/ic_pdf.png',
                                        width: MediaQuery.of(context).size.width*0.06,
                                        fit: BoxFit.fill,
                                      ),
                                  SizedBox(width: 10,),
                                  Text('UMTC',style: TextStyle(
                                      color: isLightTheme(context)?Colors.black:Colors.white,
                                      fontWeight: FontWeight.normal,
                                      fontStyle: FontStyle.italic,
                                      fontSize: 14
                                  ),),
                                ],
                              ),
                              SizedBox(height: 5,),
                              // Row(
                              //   children: [
                              //     RotatedBox(quarterTurns: -45,
                              //     child: Icon(Icons.label,color: Colors.grey.shade200,)),
                              //     SizedBox(width: 5,),
                              //     Text('Uncategorized',style: TextStyle(
                              //         fontSize: 12
                              //     ),),
                              //   ],
                              // )
                            ],
                          )
                          // Row(
                          //   children: [
                          //     Image.asset('assests/images/ic_pdf.png',
                          //       width: MediaQuery.of(context).size.width*0.2,
                          //       fit: BoxFit.fill,
                          //     ),
                          //     SizedBox(width: 20,),
                          //     Expanded(
                          //       child: Column(
                          //         crossAxisAlignment: CrossAxisAlignment.start,
                          //         children: [
                          //           Text('${controller.material_list.value[index].topic_name}',style: TextStyle(
                          //               fontWeight: FontWeight.bold,
                          //               fontSize: 16
                          //           ),),
                          //           SizedBox(height: 5,),
                          //           Text('UMTC',style: TextStyle(
                          //               fontWeight: FontWeight.normal,
                          //               fontStyle: FontStyle.italic,
                          //               fontSize: 14
                          //           ),),
                          //           SizedBox(height: 5,),
                          //           // Row(
                          //           //   children: [
                          //           //     RotatedBox(quarterTurns: -45,
                          //           //     child: Icon(Icons.label,color: Colors.grey.shade200,)),
                          //           //     SizedBox(width: 5,),
                          //           //     Text('Uncategorized',style: TextStyle(
                          //           //         fontSize: 12
                          //           //     ),),
                          //           //   ],
                          //           // )
                          //         ],
                          //       ),
                          //     ),
                          //   ],
                          // ),
                        ),
                      ),
                    );
                  },
                ),
              )
            ],
          ),
        );
      }
    );
  }
}
