

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:umtc/common/theme/theme.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import 'package:webview_flutter_android/webview_flutter_android.dart';
// import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

class DocumentViewer extends StatefulWidget {
  String doc_link;

  DocumentViewer(this.doc_link, {Key? key}) : super(key: key);

  @override
  State<DocumentViewer> createState() => _DocumentViewerState();
}

class _DocumentViewerState extends State<DocumentViewer> {
  // late final WebViewController? _controller;
  bool isLoaded = false;
  int PROGESS = 0, pre_pro=0;

  final GlobalKey webViewKey = GlobalKey();
  //
  // InAppWebViewController? webViewController;
  // InAppWebViewSettings settings = InAppWebViewSettings(
  //     isInspectable: kDebugMode,
  //     mediaPlaybackRequiresUserGesture: false,
  //     allowsInlineMediaPlayback: true,
  //     iframeAllow: "camera; microphone",
  //     iframeAllowFullscreen: true);
  //
  // PullToRefreshController? pullToRefreshController;
  //
  // late ContextMenu contextMenu;
  String url = "";
  @override
  void initState() {
    super.initState();

//     _controller = WebViewController();
//     _controller?.setJavaScriptMode(JavaScriptMode.unrestricted);
//     _controller?.runJavaScriptReturningResult('document.body.style.zoom = 5;');
//
//     // _controller.runJavaScript('document.body.style.zoom = 2.5;');
//     // _controller.runJavaScript("document.body.style.fontSize = '40px';");
//     // Terms & Condition
//     // _controller.setBackgroundColor(const Color(0x00000000));
//     _controller?.setNavigationDelegate(
//       NavigationDelegate(
//         // onPageStarted: (String url) =>
//         //     setState(() {
//         //       PROGESS = 0;
//         //       }
//         //       ),
//         onProgress: (int progress){
//
//           if(pre_pro<100){
//             pre_pro=progress;
//             setState(() => PROGESS = progress);
//           }
//         },
//         onPageFinished: (String url) => setState(()  {
//           print('Page Finished: URL:$url');
//           setState(() {
//             isLoaded=true;
//           });
//           // PROGESS = 100;
//
//           // if(widget.ScreenName == 'Terms & Conditions'||widget.ScreenName == 'Privacy Policy' ) {
//           //   _zoomLevel = Platform.isAndroid ? 2 : 3;
//           //   _controller.runJavaScript('document.body.style.zoom = $_zoomLevel;');
//           // }
//
//         }),
//         onWebResourceError: (error) {
//                       debugPrint('''
// Page resource error:
//   code: ${error.errorCode}
//   description: ${error.description}
//   errorType: ${error.errorType}
//   isForMainFrame: ${error.isForMainFrame}
//           ''');
//             ScaffoldMessenger.of(context)
//                 .showSnackBar(SnackBar(content: Text('$error')));
//         },
//           // onWebResourceError: (WebResourceError error) => setState(() => this.error = true),
//         onNavigationRequest: (NavigationRequest request) => NavigationDecision.navigate,
//       ),
//     );
//
//     _controller?.loadRequest(Uri.parse(widget.doc_link));

    //SECOND METHOD
//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setBackgroundColor(const Color(0x00000000))
//       ..setNavigationDelegate(
//         NavigationDelegate(
//           onProgress: (int progress) {
//             print('progess:$progress');
//
//             // setState(() {
//             PROGESS = progress;
//             //   if(progress==100){
//             //   isLoaded=true;
//             //   }
//             // });
//
//             // Update loading bar.
//           },
//           onPageStarted: (String url) {},
//           onPageFinished: (String url) {
//             // setState(() {
//             //   isLoaded=true;
//             // });
//           },
//           onUrlChange: (change) {
//             //if(change.url.contains("accounts.google.com"))
//             print("Url change:${change.url}");
//           },
//           onWebResourceError: (WebResourceError error) {
//             debugPrint('''
// Page resource error:
//   code: ${error.errorCode}
//   description: ${error.description}
//   errorType: ${error.errorType}
//   isForMainFrame: ${error.isForMainFrame}
//           ''');
//             ScaffoldMessenger.of(context)
//                 .showSnackBar(SnackBar(content: Text('$error')));
//           },
//           onNavigationRequest: (NavigationRequest request) {
//             // if (request.url.startsWith('https://www.youtube.com/')) {
//             //   return NavigationDecision.prevent;
//             // }
//             print("URL - ${request.url}");
//             if (!isLoaded) {
//               return NavigationDecision.navigate;
//             } else {
//               if (request.url
//                       .contains('https://drive.usercontent.google.com/uc') ||
//                   request.url
//                       .contains('https://drive.google.com/?usp=slides_web') ||
//                   request.url.contains('https://accounts.google.com/') ||
//                   request.url
//                       .contains('https://accounts.google.com/ServiceLogin')) {
//                 //Get.back();
//                 print(
//                     "**********************************Prevent Navigation**********************************");
//                 return NavigationDecision.prevent;
//               }
//
//               // if(request.url=='https://drive.google.com/?usp=docs_web' || request.url=='https://drive.google.com/?usp=slides_web'){
//               //   Get.back();
//               //   return NavigationDecision.prevent;
//               // }
//               // if(isLoaded==false) {
//               //   isLoaded = true;
//               //   return NavigationDecision.navigate;
//               // }else {
//               //   return NavigationDecision.prevent;
//               // }
//               return NavigationDecision.navigate;
//             }
//           },
//         ),
//       )
//       ..loadRequest(Uri.parse('${widget.doc_link}'));
  }

  @override
  Widget build(BuildContext context) {
   // print('Progress=${PROGESS}');
   // print('doc link=${widget.doc_link}');
    return Scaffold(
        appBar: AppBar(
          leading: IconButton(onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.arrow_back_ios,color: Colors.white,),),
          title: Text('Document Viewer',style: TextStyle(color: Colors.white),),
        ),
        body: PopScope(
          canPop: true,
          onPopInvoked: (didPop) {
            Get.back;
          },
          child: isLoaded == false
              ? Container(
                  height: MediaQuery.of(context).size.height,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                          child: Text(
                        '${PROGESS}%',
                        style: TextStyle(
                          color: isLightTheme(context)
                              ? Colors.black
                              : Colors.white,
                        ),
                      )),
                      Center(child: CircularProgressIndicator()),
                    ],
                  ),
                )
              : /*WebViewWidget(controller: _controller!),*/
          Container(color: Colors.black,)
          // SfPdfViewer.network(
          //     '${widget.doc_link}')
        ));
  }

  @override
  void dispose() {

    super.dispose();
  }
}
