import 'package:flutter/material.dart';
import 'package:tesp_app/app/app_constants.dart';
import 'package:tesp_app/app/app_store.dart';

class CartBadgeButton extends StatelessWidget {
  final VoidCallback onTap;
  final bool whiteBackground;

  const CartBadgeButton({
    super.key,
    required this.onTap,
    this.whiteBackground = false,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appStore,
      builder: (_, __) {
        return InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor:
                whiteBackground ? Colors.white : Colors.transparent,
                child: const Icon(Icons.shopping_cart_outlined, color: textColor),
              ),
              if (appStore.cartCount > 0)
                Positioned(
                  right: -2,
                  top: -2,
                  child: CircleAvatar(
                    radius: 9,
                    backgroundColor: greenColor,
                    child: Text(
                      '${appStore.cartCount}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}