import 'package:flutter/material.dart';
import 'package:scrapper_app/extensions/extensions.dart';
import 'package:scrapper_app/screens/details.screen.dart';
import 'package:scrapper_app/services/data_parser.service.dart';
import '../theme/colors.dart';
import 'package:html/dom.dart' as dom;

class ProductCard extends StatelessWidget {
  ProductCard({super.key, required this.element});

  final dom.Element element;
  final parser = DataParser();

  @override
  Widget build(BuildContext context) {
    final item = parser.toItem(element);
    final theme = Theme.of(context);
    final accent = AppColors.priceGreen;

    return InkWell(
      onTap: () {
        Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => DetailsScreen(item: item)));
      },
      child: Hero(
        tag: item.id,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.surface.withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Image.asset(
                      'lib/assets/images/${item.image?.imageUriFormat}',
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: AppColors.surfaceVariant,
                        child: Image.asset('lib/assets/images/_placeholder.png'),
                      ),
                    ),
                  ),
                ),
              ),
              Text(
                item.name.capitalized,
                style: theme.textTheme.titleMedium?.copyWith(fontSize: 21),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              _PricePill(price: item.price, unit: item.quantity, accent: accent),
            ],
          ),
        ),
      ),
    );
  }
}

class _PricePill extends StatelessWidget {
  const _PricePill({
    required this.price,
    required this.unit,
    required this.accent,
  });

  final String price;
  final String unit;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: accent.withValues(alpha: 0.7)),
      ),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          children: [
            TextSpan(
              text: price,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: accent,
              ),
            ),
            TextSpan(
              text: unit,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: accent.withValues(alpha: 0.85),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
