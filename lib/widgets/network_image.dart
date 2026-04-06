import 'package:flutter/material.dart';
import 'package:tesp_app/app/app_constants.dart';

class NetworkImageWidget extends StatelessWidget {
  final String url;

  const NetworkImageWidget(this.url, {super.key});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) {
        return Container(
          color: const Color(0xFFEDE8FA),
          child: const Center(
            child: Icon(Icons.image_not_supported_outlined, color: subColor),
          ),
        );
      },
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return Container(
          color: const Color(0xFFEDE8FA),
          child: const Center(
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: accentColor,
            ),
          ),
        );
      },
    );
  }
}