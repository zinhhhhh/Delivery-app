import 'package:flutter/material.dart';
import 'package:tesp_app/app/app_constants.dart';
import 'package:tesp_app/app/app_helpers.dart';
import 'package:tesp_app/app/app_store.dart';
import 'package:tesp_app/models/grocery_product.dart';
import 'package:tesp_app/screens/item_detail_page.dart';
import 'package:tesp_app/widgets/bottom_bar.dart';
import 'package:tesp_app/widgets/grocery_filter_chip.dart';
import 'package:tesp_app/widgets/network_image.dart';
import 'package:tesp_app/widgets/search_box.dart';

class VegetablesPage extends StatefulWidget {
  final String title;
  final List<GroceryProduct> products;

  const VegetablesPage({
    super.key,
    required this.title,
    required this.products,
  });

  @override
  State<VegetablesPage> createState() => _VegetablesPageState();
}

class _VegetablesPageState extends State<VegetablesPage> {
  String selectedTag = 'All';
  String keyword = '';

  List<String> get filterTags {
    final tags = <String>{};
    for (final item in widget.products) {
      tags.addAll(item.tags);
    }
    final list = tags.toList()..sort();
    return ['All', ...list];
  }

  bool _matchesSelectedTag(GroceryProduct product) {
    if (selectedTag == 'All') return true;
    return product.tags.contains(selectedTag);
  }

  List<GroceryProduct> get filtered {
    var list = widget.products.where(_matchesSelectedTag).toList();

    final q = keyword.trim().toLowerCase();
    if (q.isNotEmpty) {
      list = list.where((e) {
        return e.name.toLowerCase().contains(q) ||
            e.country.toLowerCase().contains(q) ||
            e.description.toLowerCase().contains(q) ||
            e.tags.any((t) => t.toLowerCase().contains(q));
      }).toList();
    }

    return list;
  }

  void _addItem(GroceryProduct product) {
    appStore.addToCart(product.id);
    showAppMessage(context, '${product.name} added to cart');
  }

  Widget _iconBox({
    required Widget child,
    required VoidCallback onTap,
    bool filled = false,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Container(
        width: 30,
        height: 24,
        decoration: BoxDecoration(
          color: filled ? greenColor : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: filled ? null : Border.all(color: const Color(0xFFEAE4F7)),
        ),
        child: Center(child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appStore,
      builder: (_, __) {
        return Scaffold(
          backgroundColor: bgColor,
          body: SafeArea(
            child: Stack(
              children: [
                Positioned(
                  top: -12,
                  right: -20,
                  child: Container(
                    width: 110,
                    height: 110,
                    decoration: const BoxDecoration(
                      color: Color(0xFFD8F468),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(80),
                        bottomRight: Radius.circular(20),
                        topLeft: Radius.circular(80),
                        topRight: Radius.circular(80),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 10, 18, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IconButton(
                        onPressed: () => Navigator.maybePop(context),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        icon: const Icon(
                          Icons.chevron_left,
                          color: textColor,
                          size: 20,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        widget.title,
                        style: const TextStyle(
                          color: textColor,
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 14),
                      SearchBox(
                        hint: 'Search',
                        onChanged: (value) => setState(() => keyword = value),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 34,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: filterTags.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 6),
                          itemBuilder: (_, index) {
                            final tag = filterTags[index];
                            return GroceryFilterChip(
                              label: tag,
                              selected: selectedTag == tag,
                              onTap: () => setState(() => selectedTag = tag),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                      Expanded(
                        child: filtered.isEmpty
                            ? const Center(
                          child: Text(
                            'No products found',
                            style: TextStyle(
                              color: subColor,
                              fontSize: 13,
                            ),
                          ),
                        )
                            : ListView.separated(
                          itemCount: filtered.length,
                          separatorBuilder: (_, __) =>
                          const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final product = filtered[index];
                            final isFav = appStore.isFavorite(product.id);
                            final qty = appStore.quantityOf(product.id);

                            return InkWell(
                              borderRadius: BorderRadius.circular(10),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        ItemDetailPage(product: product),
                                  ),
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: const Color(0xFFEAE4F7),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    ClipRRect(
                                      borderRadius:
                                      BorderRadius.circular(10),
                                      child: SizedBox(
                                        width: 92,
                                        height: 82,
                                        child: NetworkImageWidget(
                                          product.imageUrl,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            product.name,
                                            maxLines: 1,
                                            overflow:
                                            TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              color: textColor,
                                              fontSize: 13,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '${product.price.toStringAsFixed(2)} €',
                                            style: const TextStyle(
                                              color: textColor,
                                              fontSize: 18,
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                          Text(
                                            '/ ${product.unit}',
                                            style: const TextStyle(
                                              color: subColor,
                                              fontSize: 11,
                                            ),
                                          ),
                                          const SizedBox(height: 7),
                                          if (qty > 0)
                                            Text(
                                              'In cart: $qty',
                                              style: const TextStyle(
                                                color: accentColor,
                                                fontSize: 10,
                                                fontWeight:
                                                FontWeight.w700,
                                              ),
                                            ),
                                          const SizedBox(height: 8),
                                          Row(
                                            children: [
                                              _iconBox(
                                                onTap: () {
                                                  appStore.toggleFavorite(
                                                    product.id,
                                                  );
                                                },
                                                child: Icon(
                                                  isFav
                                                      ? Icons.favorite
                                                      : Icons
                                                      .favorite_border,
                                                  size: 14,
                                                  color: isFav
                                                      ? accentColor
                                                      : subColor,
                                                ),
                                              ),
                                              const SizedBox(width: 6),
                                              _iconBox(
                                                filled: true,
                                                onTap: () => _addItem(product),
                                                child: const Icon(
                                                  Icons.shopping_cart_outlined,
                                                  size: 14,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const BottomBar(index: 0),
                    ],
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