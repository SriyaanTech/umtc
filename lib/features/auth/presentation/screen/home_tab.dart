import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:marquee/marquee.dart';
import 'package:umtc/features/auth/presentation/controllers/home_tab_controller.dart';

class HomeTab extends GetView<HomeTabController> {
  var controller = Get.put(HomeTabController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        height: MediaQuery.of(context).size.height,
        margin: EdgeInsets.only(top: 5),
        // color: Colors.red,
        child: controller.isLoading.value
            ? Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child:Image.asset('assests/images/ic_dash_banner.jpeg'),
                    ),
                    SizedBox(height: 10,),
                    Center(
                      child: Container(
                        height: 50,
                        width: double.infinity,
                        // color: Colors.blue[50],
                        child: Marquee(
                          text: 'Welcome to UK Marine Training Centre',
                          style: TextStyle(fontSize: 24, color: const Color(0XFF0253a2)),
                          scrollAxis: Axis.horizontal,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          blankSpace: 20.0,
                          velocity: 50.0,
                          pauseAfterRound: Duration(seconds: 1),
                          startPadding: 10.0,
                          accelerationDuration: Duration(seconds: 1),
                          accelerationCurve: Curves.linear,
                          decelerationDuration: Duration(milliseconds: 500),
                          decelerationCurve: Curves.easeOut,
                        ),
                      ),
                    ),
                    // Center(
                    //   child: Padding(
                    //     padding: const EdgeInsets.all(16.0),
                    //     child: Column(
                    //       mainAxisAlignment: MainAxisAlignment.center,
                    //       children: [
                    //         // Logo Section
                    //         Container(
                    //           width: 100,
                    //           height: 100,
                    //           decoration: BoxDecoration(
                    //             shape: BoxShape.circle,
                    //             border: Border.all(color: Colors.blue, width: 3),
                    //           ),
                    //           child: Center(
                    //             child: Text(
                    //               'UMTC',
                    //               style: TextStyle(
                    //                 fontSize: 24,
                    //                 fontWeight: FontWeight.bold,
                    //                 color: Colors.blue,
                    //               ),
                    //             ),
                    //           ),
                    //         ),
                    //         SizedBox(height: 20),
                    //
                    //         // Main Title
                    //         Text(
                    //           'UK MARINE TRAINING CENTER',
                    //           textAlign: TextAlign.center,
                    //           style: TextStyle(
                    //             fontSize: 24,
                    //             fontWeight: FontWeight.bold,
                    //             color: Colors.blue[900],
                    //           ),
                    //         ),
                    //         SizedBox(height: 10),
                    //
                    //         // Subtitle
                    //         Text(
                    //           '(UMTC)',
                    //           style: TextStyle(
                    //             fontSize: 20,
                    //             fontWeight: FontWeight.bold,
                    //             color: Colors.red,
                    //           ),
                    //         ),
                    //         SizedBox(height: 20),
                    //
                    //         // Description
                    //         Text(
                    //           'Oral & Written exam preparation for UK MCA COC\nOnline & Offline live classes',
                    //           textAlign: TextAlign.center,
                    //           style: TextStyle(
                    //             fontSize: 16,
                    //             color: Colors.black,
                    //           ),
                    //         ),
                    //         SizedBox(height: 20),
                    //
                    //         // Course Info
                    //         Text(
                    //           'Management Engineer (2nd & chief)',
                    //           textAlign: TextAlign.center,
                    //           style: TextStyle(
                    //             fontSize: 18,
                    //             fontWeight: FontWeight.bold,
                    //             color: Colors.red[900],
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    // ),
                    Container(
                      height: 200,
                      child: CarouselSlider(
                        // options: CarouselOptions(),
                        options: CarouselOptions(
                          height: MediaQuery.of(context).size.height * 0.4,
                          aspectRatio: 16 / 9,
                          viewportFraction: 1,
                          //0.8,
                          initialPage: 0,
                          enableInfiniteScroll: true,
                          reverse: false,
                          autoPlay: true,
                          autoPlayInterval: Duration(seconds: 3),
                          autoPlayAnimationDuration: Duration(milliseconds: 800),
                          autoPlayCurve: Curves.fastOutSlowIn,
                          enlargeCenterPage: true,
                          enlargeFactor: 1,
                          // onPageChanged: callbackFunction,
                          scrollDirection: Axis.horizontal,
                        ),
                        items: (controller.list.value.map((value) {
                          return Builder(
                            builder: (BuildContext context) {
                              return Container(
                                  width: MediaQuery.of(context).size.width,
                                  // margin: EdgeInsets.symmetric(horizontal: 5.0),
                                  decoration: BoxDecoration(
                                      // color: Colors.amber
                                      ),
                                  child: Image.network(
                                    'https://umtcindia.co.in/web-admin/upload/${value['banner_image']}',
                                    fit: BoxFit.contain,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Image.asset("assests/images/no_image.png" ,fit: BoxFit.contain,);
                                    },
                                  ));
                            },
                          );
                        }).toList()) as List<Widget>,
                        // items: [1,2,3,4,5].map((i) {
                        //   return Builder(
                        //     builder: (BuildContext context) {
                        //       return Container(
                        //           width: MediaQuery.of(context).size.width,
                        //           // margin: EdgeInsets.symmetric(horizontal: 5.0),
                        //           decoration: BoxDecoration(
                        //               color: Colors.amber
                        //           ),
                        //           child: Image.asset('assests/images/banner.jpg', fit: BoxFit.fill,)
                        //       );
                        //     },
                        //   );
                        // }).toList(),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    // Padding(
                    //   padding: EdgeInsets.only(left: 10, right: 10),
                    //   child: Text(
                    //     'SPECIALLY RECOMMENDED FOR YOU',
                    //     style:
                    //         TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    //   ),
                    // ),
                    SizedBox(
                      height: 10,
                    ),
                    // Container(
                    //   height: 200,
                    //   child: CarouselSlider(
                    //     // options: CarouselOptions(),
                    //     options: CarouselOptions(
                    //       height: MediaQuery.of(context).size.height * 0.4,
                    //       aspectRatio: 16 / 9,
                    //       viewportFraction: 0.8,
                    //       //0.8,
                    //       initialPage: 0,
                    //       enableInfiniteScroll: true,
                    //       reverse: false,
                    //       autoPlay: true,
                    //       autoPlayInterval: Duration(seconds: 3),
                    //       autoPlayAnimationDuration: Duration(milliseconds: 800),
                    //       autoPlayCurve: Curves.fastOutSlowIn,
                    //       enlargeCenterPage: true,
                    //       enlargeFactor: 0.3,
                    //       // onPageChanged: callbackFunction,
                    //       scrollDirection: Axis.horizontal,
                    //     ),
                    //     items: (controller.list_offer.value.map((value) {
                    //       return Builder(
                    //         builder: (BuildContext context) {
                    //           return Container(
                    //               width: MediaQuery.of(context).size.width,
                    //               // margin: EdgeInsets.symmetric(horizontal: 5.0),
                    //               decoration: BoxDecoration(color: Colors.white),
                    //               child: Image.network(
                    //                 'https://umtcindia.co.in/web-admin/upload/${value['banner_image']}',
                    //                 fit: BoxFit.contain,
                    //               ));
                    //         },
                    //       );
                    //     }).toList()) as List<Widget>,
                    //     // items: [1,2,3,4,5].map((i) {
                    //     //   return Builder(
                    //     //     builder: (BuildContext context) {
                    //     //       return Container(
                    //     //           width: MediaQuery.of(context).size.width,
                    //     //           // margin: EdgeInsets.symmetric(horizontal: 5.0),
                    //     //           decoration: BoxDecoration(
                    //     //               color: Colors.amber
                    //     //           ),
                    //     //           child: Image.asset('assests/images/banner.jpg', fit: BoxFit.fill,)
                    //     //       );
                    //     //     },
                    //     //   );
                    //     // }).toList(),
                    //   ),
                    // ),
                    SizedBox(height: 10,),
                    Center(
                      child: Container(
                        height: 50,
                        width: double.infinity,
                        color: Colors.blue[50],
                        child: Marquee(
                          text: 'This is demo news section for the candidates of UK Marine Training Center. This is news section.',
                          style: TextStyle(fontSize: 24, color: Colors.blue),
                          scrollAxis: Axis.horizontal,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          blankSpace: 20.0,
                          velocity: 50.0,
                          pauseAfterRound: Duration(seconds: 1),
                          startPadding: 10.0,
                          accelerationDuration: Duration(seconds: 1),
                          accelerationCurve: Curves.linear,
                          decelerationDuration: Duration(milliseconds: 500),
                          decelerationCurve: Curves.easeOut,
                        ),
                      ),
                    ),
                  ],
                ),
            ),
      );
    });
  }
}
