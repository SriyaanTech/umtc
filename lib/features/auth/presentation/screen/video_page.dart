import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umtc/features/auth/presentation/controllers/study_material_controller.dart';
import 'package:umtc/features/auth/presentation/screen/video_player_screen.dart';

class VideoPage extends StatelessWidget {
   VideoPage({Key? key}) : super(key: key);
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
                decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    label: Text('Search Here'),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(35)),
                    ),
                    isDense: true),
                onChanged: (value) {
                  controller.searchVideo(value);
                },
              ),
              SizedBox(
                height: 20,
              ),
              // Align(alignment:Alignment.centerLeft,child: Text('VIDEO (${controller.video_list.value==null?0:controller.video_list.value.length})')),
              // SizedBox(height: 20,),
              Expanded(
                child: ListView.builder(
                  itemCount: controller.video_list.value.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        Get.to(PlayVideoFromYoutube(controller.video_list.value[index].youtube_link!));
                      },
                      child: Card(
                        elevation: 5,
                        borderOnForeground: true,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: Padding(
                          padding:
                              EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                          child: Row(
                            children: [
                              Image.asset(
                                'assests/images/ic_video.png',
                                width: MediaQuery.of(context).size.width * 0.1,
                                fit: BoxFit.fill,
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Expanded(
                                child: Text(
                                  '${controller.video_list.value[index].topic_name}',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold, fontSize: 16),
                                ),
                              ),
                            ],
                          ),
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
