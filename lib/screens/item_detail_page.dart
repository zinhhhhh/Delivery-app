import 'package:flutter/material.dart';
import 'package:tesp_app/app/app_constants.dart';
import 'package:tesp_app/app/app_helpers.dart';
import 'package:tesp_app/app/app_store.dart';
import 'package:tesp_app/models/grocery_product.dart';
import 'package:tesp_app/widgets/network_image.dart';

class ItemDetailPage extends StatelessWidget {
  final GroceryProduct product;

  const ItemDetailPage({super.key, required this.product});

  Widget _dot(bool active) {
    return Container(
      width: active ? 10 : 4,
      height: 4,
      decoration: BoxDecoration(
        color: active ? Colors.white : Colors.white.withOpacity(.55),
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appStore,
      builder: (_, __) {
        final isFav = appStore.isFavorite(product.id);
        final qty = appStore.quantityOf(product.id);

        return Scaffold(
          backgroundColor: bgColor,
          body: SafeArea(
            child: Column(
              children: [
                Stack(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 255,
                      child: NetworkImageWidget(product.imageUrl),
                    ),
                    Positioned(
                      top: 10,
                      left: 10,
                      child: InkWell(
                        onTap: () => Navigator.pop(context),
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(.95),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.chevron_left,
                            color: textColor,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 14,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _dot(false),
                          const SizedBox(width: 4),
                          _dot(true),
                          const SizedBox(width: 4),
                          _dot(false),
                        ],
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.name,
                          style: const TextStyle(
                            color: textColor,
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${product.price.toStringAsFixed(2)} € / ${product.unit}',
                          style: const TextStyle(
                            color: textColor,
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          product.country,
                          style: const TextStyle(
                            color: greenColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'Spain',
                          style: TextStyle(
                            color: textColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          product.description,
                          style: const TextStyle(
                            color: subColor,
                            fontSize: 12,
                            height: 1.6,
                          ),
                        ),
                        const Spacer(),
                        if (qty > 0)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Text(
                              '$qty item${qty > 1 ? 's' : ''} in cart',
                              style: const TextStyle(
                                color: accentColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        Row(
                          children: [
                            InkWell(
                              onTap: () {
                                appStore.toggleFavorite(product.id);
                                showAppMessage(
                                  context,
                                  isFav
                                      ? 'Removed from favorites'
                                      : 'Added to favorites',
                                );
                              },
                              borderRadius: BorderRadius.circular(10),
                              child: Container(
                                width: 48,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: const Color(0xFFEAE4F7),
                                  ),
                                ),
                                child: Icon(
                                  isFav
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: isFav ? accentColor : subColor,
                                  size: 20,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: SizedBox(
                                height: 44,
                                child: FilledButton(
                                  onPressed: () {
                                    appStore.addToCart(product.id);
                                    showAppMessage(
                                      context,
                                      '${product.name} added to cart',
                                    );
                                  },
                                  style: FilledButton.styleFrom(
                                    backgroundColor: greenColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  child: Text(
                                    qty > 0
                                        ? 'ADD TO CART ($qty)'
                                        : 'ADD TO CART',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}