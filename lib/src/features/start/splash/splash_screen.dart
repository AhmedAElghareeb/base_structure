import 'package:base_structure/src/core/components/assets_widgets/image_widget.dart';
import 'package:base_structure/src/core/extensions/assets_extension.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: ImageWidget(assetImage: 'empty_documents.png'.addImageAsset()),
      ),
    );
  }
}
