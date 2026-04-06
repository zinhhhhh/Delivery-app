import 'package:flutter/material.dart';
import 'package:tesp_app/app/app_constants.dart';
import 'package:tesp_app/data/mock_data.dart';
import 'package:tesp_app/screens/vegetables_page.dart';
import 'package:tesp_app/widgets/bottom_bar.dart';
import 'package:tesp_app/widgets/network_image.dart';
import 'package:tesp_app/widgets/search_box.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  String keyword = '';

  void _openCategory(String id, String name) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VegetablesPage(
          title: name,
          products: getProductsByCategory(id),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = keyword.trim().toLowerCase();
    final filtered = categories.where((e) {
      if (q.isEmpty) return true;
      return e.name.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Padding(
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
              const Text(
                'Categories',
                style: TextStyle(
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
              const SizedBox(height: 16),
              Expanded(
                child: filtered.isEmpty
                    ? _CategoryEmptyState(keyword: keyword)
                    : GridView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: filtered.length,
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: .90,
                  ),
                  itemBuilder: (context, index) {
                    final item = filtered[index];

                    return InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: () => _openCategory(item.id, item.name),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: const Color(0xFFEAE4F7),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(10),
                              ),
                              child: SizedBox(
                                width: double.infinity,
                                height: 78,
                                child: NetworkImageWidget(item.imageUrl),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(10, 8, 10, 0),
                              child: Text(
                                item.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: textColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(10, 3, 10, 0),
                              child: Text(
                                '(${item.count})',
                                style: const TextStyle(
                                  color: Color(0xFFB7AECE),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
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
      ),
    );
  }
}

class _CategoryEmptyState extends StatelessWidget {
  final String keyword;

  const _CategoryEmptyState({required this.keyword});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'No categories found for "$keyword"',
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: subColor,
          fontSize: 13,
        ),
      ),
    );
  }
}