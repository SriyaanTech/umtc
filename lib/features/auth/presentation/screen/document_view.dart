import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
// import 'package:webview_flutter_plus/webview_flutter_plus.dart';

import '../../../../common/theme/theme.dart';

class DocumentsViewerPage extends StatefulWidget {
  String doc_link;
   DocumentsViewerPage(this.doc_link,{super.key});

  @override
  State<DocumentsViewerPage> createState() => _DocumentsViewerPageState();
}

class _DocumentsViewerPageState extends State<DocumentsViewerPage> {
  // late WebViewControllerPlus _controler;
  late final WebViewController _controller;
  bool isLoaded=false;
  int PROGESS=0;

  @override
  void initState() {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) {
            //print('on request isLoaded:$isLoaded');
            if(isLoaded){
              return NavigationDecision.prevent;
            }else{
              return NavigationDecision.navigate;
            }
          },
          onProgress: (progress) {
            setState(() {
              PROGESS = progress;
              isLoaded = progress == 100;
            });
          },
          onPageStarted: (_) {
            setState(() {
              isLoaded = false;
            });
          },
          onPageFinished: (_) {
            setState(() {
              isLoaded = true;
            });
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.doc_link));
    // _controler = WebViewControllerPlus()
    //   ..setJavaScriptMode(JavaScriptMode.unrestricted)
    //   ..setBackgroundColor(const Color(0x00000000))
    //   // ..setUserAgent("userAgent")
    //   ..setNavigationDelegate(
    //     NavigationDelegate(
    //       onNavigationRequest: (request) {
    //         print('on request isLoaded:$isLoaded');
    //         if(isLoaded){
    //           return NavigationDecision.prevent;
    //         }else{
    //           return NavigationDecision.navigate;
    //         }
    //       },
    //       onProgress: (progress) {
    //         PROGESS=progress;
    //         print('progress:$progress');
    //         if(progress==100) {
    //           setState(() {
    //             isLoaded = true;
    //             print('isLoaded:$isLoaded');
    //           });
    //         }else{
    //           setState(() {
    //
    //           });
    //         }
    //       },
    //       onPageStarted: (url) {
    //         _controler.onLoaded((msg) {
    //
    //           // _controler.getWebViewHeight().then((value) {
    //           //   var height = int.parse(value.toString()).toDouble();
    //           //   if (height != _height) {
    //           //     if (kDebugMode) {
    //           //       print("Height is: $value");
    //           //     }
    //           //     setState(() {
    //           //       _height = height;
    //           //     });
    //           //   }
    //           // });
    //         });
    //       },
    //     ),
    //   )
    //   ..loadRequest(Uri.parse(widget.doc_link));

    getUserAgent();
    super.initState();
  }

  double _height = 0.1;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        leading: IconButton(onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_ios,color: Colors.white,),),
        title: const Text('Document Viewer',style: TextStyle(color: Colors.white),),
      ),
      body: isLoaded==false?Container(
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
      ):
      WebViewWidget(
        controller: _controller,

      ),
    );
  }

  @override
  void dispose() {

   // _controler.server.close();
    super.dispose();
  }

  void getUserAgent()async {
   // print('UserAgent;${await _controler.getUserAgent()}');
  }
}
