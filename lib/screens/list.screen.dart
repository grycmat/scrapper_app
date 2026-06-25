import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/product_card.dart';
import 'package:html/dom.dart' as dom;

class ListScreen extends StatelessWidget {
  const ListScreen({super.key, required this.items});

  final List<dom.Element> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                child: Row(
                  children: [
                    const Icon(Icons.search, size: 26),
                    Expanded(
                      child: Text(
                        'Warzywa w chuj',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: AppColors.mint,
                        ),
                      ),
                    ),
                    const Icon(Icons.account_circle_outlined, size: 28),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: items.isNotEmpty
                    ? (GridView.builder(
                        padding: const EdgeInsets.fromLTRB(20, 40, 20, 20),
                        itemCount: items.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 40,
                              childAspectRatio: 0.72,
                            ),
                        itemBuilder: (context, i) =>
                            ProductCard(element: items[i]),
                      ))
                    : Center(
                        child: SizedBox(
                          height: 100,
                          width: 100,
                          child: CircularProgressIndicator(),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const AppBottomNav(
        currentIndex: 0,
        items: [
          NavItem(icon: Icons.storefront_outlined, label: 'Giełdy'),
          NavItem(icon: Icons.show_chart, label: 'Szczegóły'),
          NavItem(icon: Icons.shopping_basket_outlined, label: 'Obserwowane'),
          NavItem(icon: Icons.settings_outlined, label: 'Ustawienia'),
        ],
      ),
    );
  }
}
