import 'package:flutter/material.dart';
import 'package:scrapper_app/model/item.model.dart';
import '../theme/colors.dart';
import '../widgets/product_card.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({super.key, required this.items});

  final List<Item> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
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
                      'Notowania Warzyw',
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
                          ProductCard(item: items[i]),
                    ))
                  : const Center(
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
    );
  }
}
