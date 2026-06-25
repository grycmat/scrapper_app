import 'package:flutter/material.dart';
import 'package:scrapper_app/consts/consts.dart';
import 'package:scrapper_app/extensions/extensions.dart';
import 'package:scrapper_app/main.dart';
import 'package:scrapper_app/model/item.model.dart';
import 'package:scrapper_app/services/api.service.dart';
import 'package:scrapper_app/services/data_parser.service.dart';
import '../theme/colors.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/common.dart';
import '../widgets/provider_tile.dart';
import 'package:html/dom.dart' as dom;
import 'package:http/http.dart' as http;

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key, required this.item});

  final Item item;

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  bool dataLoaded = false;
  Item? itemData;
  bool dataLoading = false;
  List<Item> markets = [];

  Future<List<dom.Element>> fetchData() async {
    try {
      final apiService = getIt.get<ApiService>();
      final rows = await apiService.getData('$mainUrl${widget.item.url}');

      return rows;
    } catch (e) {
      print(e.toString());
    }
    return [];
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!dataLoaded) {
        setState(() {
          dataLoading = true;
        });
        final data = await fetchData();

        final dataParser = getIt.get<DataParser>();
        final items = data.map((item) => dataParser.toItem(item)).toList();
        print(items.length);
        setState(() {
          markets = items;
          dataLoaded = true;
          dataLoading = false;
        });
      }
    });

    final theme = Theme.of(context);
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () => fetchData(),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  _Hero(item: widget.item),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                    child: Row(
                      crossAxisAlignment: .baseline,
                      textBaseline: .alphabetic,
                      children: [
                        Text(
                          'Ostatnie ceny',
                          style: theme.textTheme.titleLarge,
                        ),
                        const Spacer(),
                        Text(
                          'Dostępne w ${markets.length.toString()} miejsc',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                childCount: markets.length,
                (context, index) => MarketTile(market: markets[index]),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: const AppBottomNav(
        currentIndex: 1,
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

class _Hero extends StatelessWidget {
  const _Hero({required this.item});

  final Item item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      height: 460,
      child: Hero(
        tag: item.id,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'lib/assets/images/${item.image?.imageUriFormat}',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: AppColors.surfaceVariant,
                child: Image.asset('lib/assets/images/_placeholder.png'),
              ),
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.45, 1.0],
                  colors: [Colors.transparent, AppColors.background],
                ),
              ),
            ),
            // Top action bar.
            Positioned(
              top: 0,
              left: 20,
              right: 20,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Row(
                    children: [
                      GlassIconButton(
                        icon: Icons.arrow_back,
                        onTap: () => Navigator.maybePop(context),
                      ),
                      const Spacer(),
                      const GlassIconButton(icon: Icons.favorite_border),
                    ],
                  ),
                ),
              ),
            ),
            // Glassy info overlay.
            Positioned(
              left: 20,
              right: 20,
              bottom: 28,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceOverlay,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.glassBorder),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(right: 18.0),
                              child: TagPill(label: 'Warzywa'),
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '${item.price} zł',
                                style: theme.textTheme.displayLarge,
                              ),
                              Text(
                                'średnio za ${item.quantity}',
                                style: theme.textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        item.name.capitalizedWords,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontSize: 30,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
