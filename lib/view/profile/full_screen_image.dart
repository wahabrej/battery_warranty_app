import 'package:bettery_warranty/utils/utils.dart';
import 'package:flutter/material.dart';

class FullScreenImage extends StatelessWidget {
  final String imageUrl;
  final bool isNetworkImage;

  const FullScreenImage(
      {super.key, required this.imageUrl, required this.isNetworkImage});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: Utils.backArrowButton(context: context),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
          child: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Center(
          child: Hero(
            tag: "fullScreenImage",
            child: isNetworkImage
                ? Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null)
                        return child; // Image is fully loaded
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                  (loadingProgress.expectedTotalBytes ?? 1)
                              : null,
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(Icons
                          .error); // Show an error icon if the image fails to load
                    },
                  )
                : Image.asset(
                    imageUrl,
                    fit: BoxFit.cover,
                  ),
          ),
        ),
      )),
    );
  }
}
