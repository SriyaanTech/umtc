import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umtc/features/auth/presentation/controllers/home_controller.dart';

class MyBatchPage extends StatelessWidget {
  // const MyBatchPage({Key? key}) : super(key: key);
  HomeController controllerHome=Get.find();
  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.indigo,
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                controllerHome.current_page.value=1;
              },
              child: CircleAvatar(
                backgroundColor: Colors.red,
                radius: MediaQuery.of(context).size.width*0.15,
                child: ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(MediaQuery.of(context).size.width*0.15)),
                  clipBehavior: Clip.hardEdge,
                  child: Image.asset('assests/images/batch_emty.jpeg',
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20,),
            GestureDetector(
                onTap: () {
                  controllerHome.current_page.value=1;
                },
                child: Text('Click here to open  Batches',style: TextStyle(fontSize: 18),))
          ],
        ),
      ),
    );
  }
}
