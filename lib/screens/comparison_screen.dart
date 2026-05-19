import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class ComparisonScreen extends StatelessWidget {
  const ComparisonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
    final isDark = provider.isDarkMode;

    final cardBg = isDark ? const Color(0xFF16181F) : Colors.white;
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
            constraints: const BoxConstraints(maxWidth: 1000),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Comparatif des villes', style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: textColor, fontSize: 32)),
                const SizedBox(height: 8),
                Text('Comparez instantanément les données météorologiques clés de différentes métropoles.', style: GoogleFonts.outfit(color: subTextColor, fontSize: 16)),
                const SizedBox(height: 40),
                
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildCityCol('Paris', '24°', 'Ciel Dégagé', '64%', '12 km/h', '2 (Faible)', Colors.amber, cardBg, cardBorder, shadow, textColor, subTextColor),
                      const SizedBox(width: 24),
                      _buildCityCol('Dakar', '31°', 'Ensoleillé', '78%', '16 km/h', '11+ (Extrême)', Colors.redAccent, cardBg, cardBorder, shadow, textColor, subTextColor),
                      const SizedBox(width: 24),
                      _buildCityCol('Tokyo', '19°', 'Averses', '82%', '8 km/h', '0 (Nuit)', Colors.blue, cardBg, cardBorder, shadow, textColor, subTextColor),
                      const SizedBox(width: 24),
                      _buildCityCol('New York', '22°', 'Nuageux', '45%', '18 km/h', '6 (Élevé)', Colors.blueGrey, cardBg, cardBorder, shadow, textColor, subTextColor),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCityCol(String city, String temp, String desc, String hum, String wind, String uv, Color color, Color cardBg, BoxBorder border, List<BoxShadow> shadow, Color textColor, Color subTextColor) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: cardBg, 
        borderRadius: BorderRadius.circular(24),
        border: border,
        boxShadow: shadow,
      ),
      child: Column(
        children: [
          Text(city, style: GoogleFonts.outfit(color: textColor, fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Text(temp, style: GoogleFonts.outfit(color: color, fontSize: 48, fontWeight: FontWeight.bold, height: 1)),
          const SizedBox(height: 6),
          Text(desc, style: GoogleFonts.outfit(color: subTextColor, fontSize: 14)),
          const SizedBox(height: 32),
          _buildStat('Humidité', hum, textColor, subTextColor),
          const Divider(color: Colors.white10, height: 24),
          _buildStat('Vent', wind, textColor, subTextColor),
          const Divider(color: Colors.white10, height: 24),
          _buildStat('Indice UV', uv, textColor, subTextColor),
        ],
      ),
    );
  }

  Widget _buildStat(String label, String value, Color textColor, Color subTextColor) {
    return Column(
      children: [
        Text(label, style: GoogleFonts.outfit(color: subTextColor, fontSize: 13, fontWeight: FontWeight.w500)),
        const SizedBox(height: 4),
        Text(value, style: GoogleFonts.outfit(color: textColor, fontWeight: FontWeight.bold, fontSize: 16)),
      ],
    );
  }
}
