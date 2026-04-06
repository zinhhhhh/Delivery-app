import 'package:flutter/material.dart';
import 'package:tesp_app/app/app_constants.dart';
import 'package:tesp_app/app/app_helpers.dart';
import 'package:tesp_app/app/app_store.dart';

class BottomBar extends StatelessWidget {
  final int index;

  const BottomBar({super.key, required this.index});

  Color _itemColor(int i) {
    return i == index ? accentColor : const Color(0xFFC5B9E6);
  }

  Widget _navItem({
    required BuildContext context,
    required int i,
    required Widget child,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => openBottomTab(context, i),
      child: SizedBox(
        width: 52,
        height: 34,
        child: Center(child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appStore,
      builder: (_, __) {
        return Container(
          padding: const EdgeInsets.fromLTRB(10, 8, 10, 16),
          color: bgColor,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(
                context: context,
                i: 0,
                child: Icon(
                  Icons.grid_view_rounded,
                  size: 18,
                  color: _itemColor(0),
                ),
              ),
              _navItem(
                context: context,
                i: 1,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(
                      Icons.shopping_cart_outlined,
                      size: 18,
                      color: _itemColor(1),
                    ),
                    if (appStore.cartCount > 0)
                      Positioned(
                        right: -8,
                        top: -7,
                        child: Container(
                          constraints: const BoxConstraints(
                            minWidth: 16,
                            minHeight: 16,
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFDDF76D),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Text(
                              '${appStore.cartCount}',
                              style: const TextStyle(
                                color: textColor,
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              _navItem(
                context: context,
                i: 2,
                child: Icon(
                  Icons.person_outline_rounded,
                  size: 18,
                  color: _itemColor(2),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}