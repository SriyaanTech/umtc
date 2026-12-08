import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umtc/features/auth/presentation/controllers/splash_controller.dart';

class SplashScreen extends GetView<SplashController> {

  var controller=Get.put(SplashController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          decoration: BoxDecoration(
             image: DecorationImage(
               image:AssetImage( 'assests/images/splash_bg.jpeg'),
             )
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assests/images/splash_w_bg.png',
                width: MediaQuery.of(context).size.width*0.4,
                height: MediaQuery.of(context).size.width*0.4,
              ),
              SizedBox(height: 20,),
              CircularProgressIndicator()
            ],
          ),
        ),
      ),
    );
  }
}
