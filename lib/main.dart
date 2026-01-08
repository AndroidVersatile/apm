import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:apm_app/provider/distributor_provider.dart';
import 'package:apm_app/provider/recharge_provider.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:open_file/open_file.dart';

import 'Screens/recharge_login_screen.dart';
import 'Screens/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Permission.camera.request();
  await Permission.microphone.request();
  await Permission.storage.request();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => LoginProvider()),
        ChangeNotifierProvider(create: (context) => DistributorVendorProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

//
// import 'dart:async';
// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter_inappwebview/flutter_inappwebview.dart';
// import 'package:open_file/open_file.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:permission_handler/permission_handler.dart';
//
// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: const WebviewDownloadTest(),
//     );
//   }
// }
//
// class WebviewDownloadTest extends StatefulWidget {
//   final InAppWebViewController? preloadedController;
//
//   const WebviewDownloadTest({
//     super.key,
//     this.preloadedController,
//   });
//
//   @override
//   State<WebviewDownloadTest> createState() => _WebviewDownloadTestState();
// }
//
// class _WebviewDownloadTestState extends State<WebviewDownloadTest> {
//   InAppWebViewController? webViewController;
//   bool isLoading = true;
//   final GlobalKey<State> _keyLoader = GlobalKey<State>();
//
//   @override
//   void initState() {
//     super.initState();
//     webViewController = widget.preloadedController;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: WillPopScope(
//         onWillPop: _onWillPop,
//         child: Scaffold(
//           body: Column(
//             children: [
//               Expanded(
//                 child: Stack(
//                   children: [
//                     InAppWebView(
//                       initialUrlRequest: URLRequest(
//                         url: WebUri('https://www.apmmart.in/Dashboard/NewJoining2.aspx'),
//                       ),
//                       initialSettings: InAppWebViewSettings(
//                         supportZoom: false,
//                         builtInZoomControls: false,
//                         displayZoomControls: false,
//                         useWideViewPort: true,
//                         loadWithOverviewMode: true,
//                         javaScriptEnabled: true,
//                       ),
//                       onWebViewCreated: (controller) {
//                         webViewController ??= controller;
//                         webviewJavaScriptHandlers(controller, context);
//                       },
//                       onLoadStart: (controller, url) {
//                         setState(() {
//                           isLoading = true;
//                         });
//                       },
//                       onLoadStop: (controller, url) async {
//                         setState(() {
//                           isLoading = false;
//                         });
//
//                         // 🔒 Disable pinch and double-tap zoom via meta tag injection
//                         await controller.evaluateJavascript(source: """
//                           var existing = document.querySelector('meta[name=viewport]');
//                           if (!existing) {
//                             var meta = document.createElement('meta');
//                             meta.name = 'viewport';
//                             meta.content = 'width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no';
//                             document.getElementsByTagName('head')[0].appendChild(meta);
//                           } else {
//                             existing.content = 'width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no';
//                           }
//                         """);
//                       },
//                       onDownloadStartRequest: (controller, request) async {
//                         if (request.url != null) {
//                           await controller.evaluateJavascript(
//                             source: blobToBinaryJsCode.replaceAll(
//                               "blobUrlPlaceholder",
//                               request.url.toString(),
//                             ),
//                           );
//                         }
//                       },
//                     ),
//                     if (isLoading)
//                       Center(
//                         child: Container(
//                           padding: const EdgeInsets.all(20),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(12),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black26,
//                                 blurRadius: 8,
//                                 spreadRadius: 2,
//                               ),
//                             ],
//                           ),
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             children: const [
//                               CircularProgressIndicator(),
//                               SizedBox(width: 16),
//                               Text(
//                                 "Please wait...",
//                                 style: TextStyle(
//                                   color: Colors.black87,
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Future<bool> _onWillPop() async {
//     if (webViewController != null) {
//       bool canGoBack = await webViewController!.canGoBack();
//       if (canGoBack) {
//         await webViewController!.goBack();
//         return false;
//       }
//     }
//     return true;
//   }
//
//   final String blobToBinaryJsCode = r"""
//     var xhr = new XMLHttpRequest();
//     var blobUrl = "blobUrlPlaceholder";
//     xhr.open('GET', blobUrl, true);
//     xhr.responseType = 'blob';
//     xhr.onload = function(e) {
//         if (this.status == 200) {
//             var blob = this.response;
//             var reader = new FileReader();
//             reader.readAsArrayBuffer(blob);
//             reader.onloadend = function() {
//                 var binary = '';
//                 var bytes = new Uint8Array(reader.result);
//                 var len = bytes.byteLength;
//                 for (var i = 0; i < len; i++) {
//                     binary += String.fromCharCode(bytes[i]);
//                 }
//                 var base64data = btoa(binary);
//                 window.flutter_inappwebview.callHandler('blobToBinaryHandler', base64data, 'application/vnd.ms-excel');
//             };
//         }
//     };
//     xhr.send();
//   """;
//
//   void webviewJavaScriptHandlers(
//       InAppWebViewController controller, BuildContext context) {
//     const String webViewHandlerName = 'blobToBinaryHandler';
//
//     controller.addJavaScriptHandler(
//       handlerName: webViewHandlerName,
//       callback: (data) async {
//         if (data.isNotEmpty) {
//           final String byteString = data[0];
//           final String receivedMimeType = data[1];
//           final String yourExtension =
//           _mapMimeTypeToYourExtension(receivedMimeType);
//
//           if (byteString.isNotEmpty && yourExtension.isNotEmpty) {
//             // await _createFileFromBytes(byteString,
//             //     'downloaded_file_${DateTime.now().microsecondsSinceEpoch}.$yourExtension');
//           } else {
//             ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text('Invalid binary data or MIME type.')));
//           }
//         }
//       },
//     );
//   }
//
//   String _mapMimeTypeToYourExtension(String mimeType) {
//     if (mimeType == 'application/vnd.ms-excel' ||
//         mimeType == 'application/x-excel' ||
//         mimeType == 'application/x-msexcel') {
//       return 'xls';
//     }
//     if (mimeType == 'application/pdf') return 'pdf';
//     if (mimeType == 'image/jpeg') return 'jpg';
//     if (mimeType == 'text/plain') return 'txt';
//     return 'xls';
//   }
//
//   // Future<void> _createFileFromBytes(String byteString, String fileName) async {
//   //   try {
//   //     await _requestPermissions();
//   //     Directory? directory = Directory('/storage/emulated/0/Download');
//   //     if (!await directory.exists()) {
//   //       directory = await getExternalStorageDirectory();
//   //     }
//   //
//   //     if (directory != null) {
//   //       String timestamp = DateTime.now().toIso8601String().replaceAll(':', '-');
//   //       String filePath = '${directory.path}/$timestamp-$fileName';
//   //
//   //       List<int> bytes = base64Decode(byteString);
//   //       File savedFile = File(filePath);
//   //       await savedFile.writeAsBytes(bytes);
//   //
//   //       ScaffoldMessenger.of(context).showSnackBar(
//   //         SnackBar(content: Text('File saved to: $filePath')),
//   //       );
//   //
//   //       OpenResult result = await OpenFile.open(filePath);
//   //       if (result.type != ResultType.done) {
//   //         ScaffoldMessenger.of(context).showSnackBar(
//   //           const SnackBar(content: Text('Could not open file')),
//   //         );
//   //       }
//   //     } else {
//   //       ScaffoldMessenger.of(context).showSnackBar(
//   //         const SnackBar(content: Text('Could not get directory path')),
//   //       );
//   //     }
//   //   } catch (e) {
//   //     ScaffoldMessenger.of(context).showSnackBar(
//   //       SnackBar(content: Text('Error saving file: $e')),
//   //     );
//   //   }
//   // }
//
//
// }
