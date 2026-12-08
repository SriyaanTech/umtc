import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umtc/features/auth/presentation/controllers/batch_tab_controller.dart';
import 'package:umtc/features/auth/presentation/controllers/home_controller.dart';
import 'package:umtc/features/auth/presentation/screen/chapter_list_screen.dart';

class BatchesTab extends GetView<BatchTabController> {
   var controller=Get.put(BatchTabController());
  @override
  Widget build(BuildContext context) {
    return Obx(
       () {
        return Container(
          height: MediaQuery.of(context).size.height,
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              // TextField(
              //   decoration: InputDecoration(
              //     prefixIcon:  Icon(Icons.search),
              //     label: Text('Search Here'),
              //     border: OutlineInputBorder(
              //       borderRadius: BorderRadius.all(Radius.circular(50)),
              //     ),
              //     isDense: true
              //   ),
              //   onChanged: (value) {
              //     controller.search(value);
              //   },
              // ),
              // SizedBox(height: 20,),
              Expanded(
                child: RefreshIndicator(
                  color: Colors.white,
                  backgroundColor: Theme.of(context).primaryColor,
                  displacement: 40,
                  onRefresh: ()async {
                     controller.getData("courselist");
                  },
                  child: ListView.builder(
                    physics: AlwaysScrollableScrollPhysics(),
                    itemCount: controller.batch_list.value.length,
                    itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        Get.to(ChapterListScreen(controller.batch_list.value[index]));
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
                              width: Get.width * 0.15,
                            ),
                            title: Text(
                              '${controller.batch_list.value[index].course_name}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18.0,
                                color: Colors.blue, // Set your preferred text color
                              ),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 5),
                                Text(
                                  '${controller.batch_list.value[index].add_date}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.0,
                                    color: Colors.grey, // Set your preferred text color
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  'UMTC',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12.0,
                                    color: Colors.black, // Set your preferred text color
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )


                      // Card(
                      //   shape: RoundedRectangleBorder(
                      //     borderRadius: BorderRadius.circular(25.0),
                      //   ),
                      //   child: Padding(
                      //     padding: EdgeInsets.symmetric(vertical: 10,horizontal: 25),
                      //     child: Column(
                      //       crossAxisAlignment: CrossAxisAlignment.start,
                      //       children: [
                      //         Text('${controller.batch_list.value[index].course_name}',style: TextStyle(
                      //           fontWeight: FontWeight.bold,
                      //           fontSize: 16
                      //         ),),
                      //         SizedBox(height: 5,),
                      //         Text('${controller.batch_list.value[index].add_date}',style: TextStyle(
                      //             fontWeight: FontWeight.bold,
                      //             fontSize: 14
                      //         ),),
                      //         SizedBox(height: 5,),
                      //         Row(
                      //           children: [
                      //             Image.asset('assests/images/logo_splash.png',width: Get.width*0.10,),
                      //             // CircleAvatar(
                      //             //     radius:15,
                      //             //     child: ImageIcon(AssetImage('assests/images/h_icon.png'))),
                      //             SizedBox(width: 5,),
                      //             Expanded(
                      //               child: Text('UMTC',style: TextStyle(
                      //                   fontWeight: FontWeight.bold,
                      //                   fontSize: 12
                      //               ),),
                      //             ),
                      //           ],
                      //         )
                      //       ],
                      //     ),
                      //   ),
                      // ),
                    );
                  },
                  ),
                ),
              )
            ],
          ),
        );
      }
    );
  }
}
