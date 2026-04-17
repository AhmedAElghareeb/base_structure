import 'package:base_structure/src/core/components/assets_widgets/image_widget.dart';
import 'package:base_structure/src/core/extensions/assets_extension.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String? selectedCity;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: ImageWidget(assetImage: 'empty_documents.png'.addImageAsset()),
      ),
      // body: Center(
      //   child: Padding(
      //     padding: EdgeInsetsDirectional.symmetric(
      //       horizontal: 24,
      //       vertical: 100,
      //     ),
      //     child: PhoneTextFieldWidget(
      //       controller: TextEditingController(),
      //       focusNode: FocusNode(),
      //     ),
      //   ),
      // ),
    );
  }
}
