import 'package:flutter/material.dart';
import '../theme/colors.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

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
                      'Ustawienia',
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
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  _buildSectionHeader(theme, 'Preferencje giełdy'),
                  _buildSettingTile(
                    theme,
                    icon: Icons.location_on_outlined,
                    title: 'Domyślny region',
                    subtitle: 'Wszystkie regiony (Polska)',
                  ),
                  _buildSettingTile(
                    theme,
                    icon: Icons.filter_alt_outlined,
                    title: 'Filtruj giełdy',
                    subtitle: 'Pokazuj tylko wybrane rynki hurtowe',
                  ),
                  const SizedBox(height: 24),
                  _buildSectionHeader(theme, 'Aplikacja'),
                  _buildSettingTile(
                    theme,
                    icon: Icons.dark_mode_outlined,
                    title: 'Tryb ciemny',
                    subtitle: 'Zawsze włączony (Zielony Las)',
                    trailing: Switch(
                      value: true,
                      onChanged: (_) {},
                      activeThumbColor: AppColors.priceGreen,
                    ),
                  ),
                  _buildSettingTile(
                    theme,
                    icon: Icons.notifications_none_outlined,
                    title: 'Powiadomienia o cenach',
                    subtitle: 'Ostrzegaj przy nagłych zmianach cen obserwowanych',
                  ),
                  const SizedBox(height: 24),
                  _buildSectionHeader(theme, 'O aplikacji'),
                  _buildSettingTile(
                    theme,
                    icon: Icons.info_outline,
                    title: 'Wersja',
                    subtitle: '1.0.0 (MVP)',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(ThemeData theme, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, left: 10),
      child: Text(
        title.toUpperCase(),
        style: theme.textTheme.labelMedium?.copyWith(
          color: AppColors.mint,
          letterSpacing: 1.0,
        ),
      ),
    );
  }

  Widget _buildSettingTile(
    ThemeData theme, {
    required IconData icon,
    required String title,
    required String subtitle,
    Widget? trailing,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
        leading: Icon(icon, color: AppColors.mint),
        title: Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(fontSize: 16),
        ),
        subtitle: Text(
          subtitle,
          style: theme.textTheme.bodyMedium,
        ),
        trailing: trailing ?? const Icon(Icons.chevron_right, color: AppColors.textTertiary),
      ),
    );
  }
}
