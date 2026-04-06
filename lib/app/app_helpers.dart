import 'package:flutter/material.dart';
import 'package:tesp_app/app/app_routes.dart';

void showAppMessage(BuildContext context, String text) {
  ScaffoldMessenger.of(context).hideCurrentSnackBar();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(text),
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    ),
  );
}

void openBottomTab(BuildContext context, int index) {
  String route = AppRoutes.categories;

  if (index == 1) {
    route = AppRoutes.checkout;
  } else if (index == 2) {
    route = AppRoutes.profile;
  }

  Navigator.pushNamedAndRemoveUntil(
    context,
    route,
        (route) => false,
  );
}