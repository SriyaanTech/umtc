import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umtc/common/theme/colors.dart';
import 'package:umtc/features/auth/presentation/controllers/login_controller.dart';

class LoginScreen extends GetView<LoginController> {
var controller=Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Align(
          alignment: Alignment.center,
          child: Container(
            // color: Colors.red.shade200,
            child: Card(
              elevation: 5,
              margin: EdgeInsets.all(10),
              child: Container(
                padding: EdgeInsets.all(20),
                child: Column(
                  // crossAxisAlignment: CrossAxisAlignment.center,
                  // mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.red,
                      radius: MediaQuery.of(context).size.width*0.15,
                      child: ClipRRect(
                        borderRadius: BorderRadius.all(Radius.circular(MediaQuery.of(context).size.width*0.15)),
                        clipBehavior: Clip.hardEdge,
                        child: Image.asset('assests/images/logo_splash.png',
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    SizedBox(height: 20,),
                    TextField(
                      controller: controller.tec_username,
                      onChanged: (value) {

                      },
                      decoration: InputDecoration(
                        hintText: 'Enter Username',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)
                        )
                      ),
                    ),
                    SizedBox(height:10,),
                    Obx(() => TextField(
                      controller: controller.tec_password,
                      obscureText: controller.isVisible.value,
                      obscuringCharacter: '*',

                      onChanged: (value) {

                      },
                      decoration: InputDecoration(
                          suffixIcon: IconButton(icon:controller.isVisible.value?Icon(Icons.visibility):Icon(Icons.visibility_off), onPressed: () {
                            if(controller.isVisible.value){
                              controller.isVisible.value=false;
                            }else{
                              controller.isVisible.value=true;
                            }
                          },),
                          hintText: 'Enter Password',
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10)
                          )
                      ),
                    ),),
                    SizedBox(height: 30,),
                    Container(
                      child: Obx(() => controller.isLoading.value?CircularProgressIndicator():TextButton(
                        child: Text(
                            "Login".toUpperCase(),
                            style: TextStyle(fontSize: 14)
                        ),
                        style: ButtonStyle(
                            padding: MaterialStateProperty.all<EdgeInsets>(EdgeInsets.all(15)),
                            foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
                            backgroundColor:  MaterialStateProperty.all<Color>(kButtonDark),
                            shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    side: BorderSide(color: Colors.grey)
                                )
                            ),
                            minimumSize: MaterialStateProperty.all<Size>(Size(150, 50))
                        ),
                        onPressed: () => controller.doLogin(controller.tec_username.text,controller.tec_password.text),
                      ),),
                    ),
                    SizedBox(width: 10),
                    // ElevatedButton(
                    //     child: Text(
                    //         "Buy now".toUpperCase(),
                    //         style: TextStyle(fontSize: 14)
                    //     ),
                    //     style: ButtonStyle(
                    //         foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
                    //         backgroundColor: MaterialStateProperty.all<Color>(Colors.red),
                    //         shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                    //             RoundedRectangleBorder(
                    //                 borderRadius: BorderRadius.zero,
                    //                 side: BorderSide(color: Colors.red)
                    //             )
                    //         )
                    //     ),
                    //     onPressed: () => null
                    // )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
