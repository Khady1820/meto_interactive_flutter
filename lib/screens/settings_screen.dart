import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
    final isDark = provider.isDarkMode;

    final cardBg = isDark ? const Color(0xFF1E1F24) : Colors.white;
    final cardBorder = Border.all(color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05));
    final textColor = isDark ? Colors.white : const Color(0xFF0F1014);
    final subTextColor = isDark ? Colors.grey : const Color(0xFF6B7280);
    final shadow = isDark ? <BoxShadow>[] : [
      BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 8))
    ];

    return Scaffold(
      backgroundColor: Colors.transparent, // Background handled by parent main_navigation
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 32),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Paramètres', style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: textColor, fontSize: 32)),
                const SizedBox(height: 8),
                Text('Configurez votre expérience météo personnelle et vos préférences.', style: GoogleFonts.outfit(color: subTextColor, fontSize: 16)),
                const SizedBox(height: 40),
                
                _buildSectionHeader(Icons.straighten, 'Unités de mesure', textColor),
                _buildCardContainer([
                  _buildToggleOption('ÉCHELLE DE TEMPÉRATURE', ['Celsius (°C)', 'Fahrenheit (°F)'], 0, isDark, textColor, subTextColor),
                  const SizedBox(height: 24),
                  const Divider(color: Colors.white10, height: 1),
                  const SizedBox(height: 24),
                  _buildToggleOption('VITESSE DU VENT', ['km/h', 'mph'], 0, isDark, textColor, subTextColor),
                ], cardBg, cardBorder, shadow),
                
                const SizedBox(height: 40),
                _buildSectionHeader(Icons.notifications_active_outlined, 'Alertes météo', textColor),
                _buildCardContainer([
                  _buildSwitchOption('Alertes de vigilance critique', 'Notifications push pour les tempêtes, inondations et vents violents.', true, textColor, subTextColor),
                  const SizedBox(height: 24),
                  const Divider(color: Colors.white10, height: 1),
                  const SizedBox(height: 24),
                  _buildSwitchOption('Résumé quotidien', 'Un briefing matinal des conditions météorologiques attendues.', false, textColor, subTextColor),
                ], cardBg, cardBorder, shadow),
                
                const SizedBox(height: 40),
                _buildSectionHeader(Icons.dark_mode_outlined, 'Apparence', textColor),
                _buildCardContainer([
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () => provider.setDarkMode(false),
                          borderRadius: BorderRadius.circular(16),
                          child: _buildThemeBox(Icons.wb_sunny_outlined, 'Clair', !isDark, isDark),
                        ),
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        child: InkWell(
                          onTap: () => provider.setDarkMode(true),
                          borderRadius: BorderRadius.circular(16),
                          child: _buildThemeBox(Icons.nightlight_round, 'Sombre', isDark, isDark),
                        ),
                      ),
                    ],
                  ),
                ], cardBg, cardBorder, shadow),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(IconData icon, String title, Color textColor) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.amber, size: 24),
          const SizedBox(width: 12),
          Text(title, style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: textColor)),
        ],
      ),
    );
  }

  Widget _buildCardContainer(List<Widget> children, Color cardBg, BoxBorder border, List<BoxShadow> shadow) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(24),
        border: border,
        boxShadow: shadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  Widget _buildToggleOption(String title, List<String> options, int selectedIndex, bool isDark, Color textColor, Color subTextColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title.toUpperCase(), style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold, color: subTextColor, letterSpacing: 1.2)),
        const SizedBox(height: 16),
        Row(
          children: options.asMap().entries.map((entry) {
            final isSelected = entry.key == selectedIndex;
            return Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: isSelected 
                      ? Colors.amber.withOpacity(0.15) 
                      : (isDark ? Colors.white.withOpacity(0.02) : Colors.black.withOpacity(0.02)),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected 
                        ? Colors.amber 
                        : (isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05)),
                    width: 1.5,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(entry.value, style: GoogleFonts.outfit(color: isSelected ? Colors.amber : textColor, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal, fontSize: 16)),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildSwitchOption(String title, String subtitle, bool value, Color textColor, Color subTextColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: textColor)),
              const SizedBox(height: 6),
              Text(subtitle, style: GoogleFonts.outfit(fontSize: 14, color: subTextColor)),
            ],
          ),
        ),
        Switch(
          value: value,
          onChanged: (v) {},
          activeColor: Colors.amber,
        ),
      ],
    );
  }

  Widget _buildThemeBox(IconData icon, String title, bool isSelected, bool isDark) {
    final boxBg = isSelected 
        ? (isDark ? const Color(0xFF0F1014) : const Color(0xFFF4F6F9))
        : (isDark ? Colors.white.withOpacity(0.02) : Colors.black.withOpacity(0.02));
    final borderColor = isSelected 
        ? Colors.amber 
        : (isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05));
    final textColor = isSelected 
        ? Colors.amber 
        : (isDark ? Colors.grey : const Color(0xFF6B7280));

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32),
      decoration: BoxDecoration(
        color: boxBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 2),
      ),
      child: Column(
        children: [
          Icon(icon, color: textColor, size: 40),
          const SizedBox(height: 16),
          Text(title, style: GoogleFonts.outfit(color: textColor, fontWeight: FontWeight.bold, fontSize: 18)),
        ],
      ),
    );
  }
}
