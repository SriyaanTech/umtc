
import 'dart:io';

// import 'package:alice/alice.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_windowmanager/flutter_windowmanager.dart';
import 'package:get/get.dart';
import 'package:no_screenshot/no_screenshot.dart';
import 'package:umtc/features/auth/presentation/screen/document_viewer_screen.dart';
import 'package:umtc/features/auth/presentation/screen/splash_screen.dart';
import 'package:umtc/flavours.dart';
import 'package:umtc/injector.dart';

import 'common/theme/theme.dart';
// final _noScreenshot = NoScreenshot.instance;

void main() async {
  F.appFlavour = Flavour.LIVE;

  WidgetsFlutterBinding.ensureInitialized();

  await init();
  runApp(const MyApp());
  // if(Platform.isAndroid){
  //   final result = await _noScreenshot.screenshotOff();
  //   print('Screenshot $result');
  // }
  // WidgetsBinding.instance.addPostFrameCallback((timeStamp)async {
  //   if(Platform.isAndroid){
  //     await FlutterWindowManager.addFlags(FlutterWindowManager.FLAG_SECURE);
  //   }
  // });
}
// Alice alice = Alice(showNotification: true,);
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _noScreenshot = NoScreenshot.instance;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    disableScreenshot();
  }
  void disableScreenshot() async {
    bool result = await _noScreenshot.screenshotOff();
    debugPrint('Screenshot Off: $result');
  }
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: F.title,
      // navigatorKey: alice.getNavigatorKey(),
      // theme: ThemeData(
      //   // This is the theme of your application.
      //   //
      //   // TRY THIS: Try running your application with "flutter run". You'll see
      //   // the application has a blue toolbar. Then, without quitting the app,
      //   // try changing the seedColor in the colorScheme below to Colors.green
      //   // and then invoke "hot reload" (save your changes or press the "hot
      //   // reload" button in a Flutter-supported IDE, or press "r" if you used
      //   // the command line to start the app).
      //   //
      //   // Notice that the counter didn't reset back to zero; the application
      //   // state is not lost during the reload. To reset the state, use hot
      //   // restart instead.
      //   //
      //   // This works for code too, not just values: Most code changes can be
      //   // tested with just a hot reload.
      //   colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      //   useMaterial3: true,
      // ),
      theme: lightTheme(context),
      darkTheme: darkTheme(context),
      home: SplashScreen(),
      // home:DocumentViewer("http://103.251.250.110:6769/API//SAP/SalesOrderReport?SQLDBName=Z_TEST_20230915&DocKey=555754&EmpCode=5"),
      // home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: F.title,
//       // navigatorKey: alice.getNavigatorKey(),
//       // theme: ThemeData(
//       //   // This is the theme of your application.
//       //   //
//       //   // TRY THIS: Try running your application with "flutter run". You'll see
//       //   // the application has a blue toolbar. Then, without quitting the app,
//       //   // try changing the seedColor in the colorScheme below to Colors.green
//       //   // and then invoke "hot reload" (save your changes or press the "hot
//       //   // reload" button in a Flutter-supported IDE, or press "r" if you used
//       //   // the command line to start the app).
//       //   //
//       //   // Notice that the counter didn't reset back to zero; the application
//       //   // state is not lost during the reload. To reset the state, use hot
//       //   // restart instead.
//       //   //
//       //   // This works for code too, not just values: Most code changes can be
//       //   // tested with just a hot reload.
//       //   colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//       //   useMaterial3: true,
//       // ),
//       theme: lightTheme(context),
//       darkTheme: darkTheme(context),
//       home: SplashScreen(),
//       // home:DocumentViewer("http://103.251.250.110:6769/API//SAP/SalesOrderReport?SQLDBName=Z_TEST_20230915&DocKey=555754&EmpCode=5"),
//      // home: const MyHomePage(title: 'Flutter Demo Home Page'),
//     );
//   }
// }

