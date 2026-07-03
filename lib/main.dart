import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:scrapper_app/services/api.service.dart';
import 'package:scrapper_app/services/data_parser.service.dart';
import 'package:scrapper_app/services/market_controller.dart';
import 'package:scrapper_app/theme/colors.dart';
import 'theme/theme.dart';
import 'screens/list.screen.dart';
import 'screens/watchlist.screen.dart';
import 'screens/settings.screen.dart';
import 'widgets/app_bottom_nav.dart';

final getIt = GetIt.instance;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  getIt.registerSingleton<ApiService>(ApiService());
  getIt.registerSingleton<DataParser>(DataParser());
  getIt.registerSingleton<MarketController>(
    MarketController(getIt.get<ApiService>(), getIt.get<DataParser>()),
  );
  runApp(const WarzywaApp());
}

class WarzywaApp extends StatelessWidget {
  const WarzywaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Warzywa',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const _Home(),
    );
  }
}

class _Home extends StatefulWidget {
  const _Home();

  @override
  State<_Home> createState() => _HomeState();
}

class _HomeState extends State<_Home> {
  int _currentIndex = 0;
  late final MarketController _controller;

  @override
  void initState() {
    super.initState();
    _controller = getIt.get<MarketController>();
    _controller.fetchItems();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        return Scaffold(
          body: IndexedStack(
            index: _currentIndex,
            children: [
              ListScreen(items: _controller.items),
              const _DetailsPlaceholder(),
              const WatchlistScreen(),
              const SettingsScreen(),
            ],
          ),
          bottomNavigationBar: AppBottomNav(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            items: const [
              NavItem(icon: Icons.storefront_outlined, label: 'Giełdy'),
              NavItem(icon: Icons.show_chart, label: 'Szczegóły'),
              NavItem(icon: Icons.shopping_basket_outlined, label: 'Obserwowane'),
              NavItem(icon: Icons.settings_outlined, label: 'Ustawienia'),
            ],
          ),
        );
      },
    );
  }
}

class _DetailsPlaceholder extends StatelessWidget {
  const _DetailsPlaceholder();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: Row(
                children: [
                  const SizedBox(width: 26),
                  Expanded(
                    child: Text(
                      'Szczegóły',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: AppColors.mint,
                      ),
                    ),
                  ),
                  const SizedBox(width: 28),
                ],
              ),
            ),
            const Spacer(),
            Icon(
              Icons.show_chart,
              size: 80,
              color: AppColors.textSecondary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                'Wybierz warzywo z zakładki Giełdy, aby zobaczyć szczegółowe ceny na rynkach hurtowych i trendy.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            const Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}
