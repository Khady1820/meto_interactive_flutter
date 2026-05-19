import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class AirQualityScreen extends StatelessWidget {
  const AirQualityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
    final isDark = provider.isDarkMode;

    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator(color: Colors.amber));
    }

    final data = provider.currentWeather!;

    final cardBg = isDark ? const Color(0xFF16181F) : Colors.white;
    final cardBorder = Border.all(color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05));
    final textColor = isDark ? Colors.white : const Color(0xFF0F1014);
    final subTextColor = isDark ? Colors.grey : const Color(0xFF6B7280);
    final shadow = isDark ? <BoxShadow>[] : [
      BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 8))
    ];

    Color aqiColor = Colors.green;
    if (data.aqiBadgeClass == 'warning') {
      aqiColor = Colors.orange;
    } else if (data.aqiBadgeClass == 'danger') {
      aqiColor = Colors.redAccent;
    }

    return Scaffold(
      backgroundColor: Colors.transparent, // Background handled by parent main_navigation
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 32),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Qualité de l\'air', style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: textColor, fontSize: 32)),
                const SizedBox(height: 8),
                Text('Indice de pollution atmosphérique actuel et détails des polluants pour ${data.city}.', style: GoogleFonts.outfit(color: subTextColor, fontSize: 16)),
                const SizedBox(height: 40),
                
                // AQI Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(40),
                  decoration: BoxDecoration(
                    color: cardBg, 
                    borderRadius: BorderRadius.circular(24),
                    border: cardBorder,
                    boxShadow: shadow,
                  ),
                  child: Column(
                    children: [
                      Icon(Icons.eco_outlined, color: aqiColor, size: 80),
                      const SizedBox(height: 24),
                      Text('${data.aqi} - ${data.aqiBadge}', style: GoogleFonts.outfit(fontSize: 36, fontWeight: FontWeight.bold, color: aqiColor)),
                      const SizedBox(height: 12),
                      Text('Pollution de l\'air à ${data.city}', style: GoogleFonts.outfit(fontSize: 20, color: textColor, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 16),
                      Text(
                        data.aqiDesc, 
                        textAlign: TextAlign.center, 
                        style: GoogleFonts.outfit(color: subTextColor, fontSize: 16, height: 1.5)
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 40),
                
                // Pollutant details
                Container(
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: cardBg, 
                    borderRadius: BorderRadius.circular(24),
                    border: cardBorder,
                    boxShadow: shadow,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Détails des polluants', style: GoogleFonts.outfit(fontSize: 22, color: textColor, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 24),
                      // Simulate a deterministic details based on the AQI hash
                      _buildPollutant('PM2.5', 'Particules fines (2.5 µm)', '${(data.aqi * 0.45).toStringAsFixed(1)}', aqiColor, (data.aqi * 0.45) / 100, isDark, textColor, subTextColor),
                      _buildPollutant('PM10', 'Particules grossières (10 µm)', '${(data.aqi * 0.65).toStringAsFixed(1)}', aqiColor, (data.aqi * 0.65) / 150, isDark, textColor, subTextColor),
                      _buildPollutant('O3', 'Ozone au niveau du sol', '${(data.aqi * 1.8).toStringAsFixed(1)}', Colors.orange, (data.aqi * 1.8) / 180, isDark, textColor, subTextColor),
                      _buildPollutant('NO2', 'Dioxyde d\'azote', '${(data.aqi * 0.3).toStringAsFixed(1)}', Colors.green, (data.aqi * 0.3) / 80, isDark, textColor, subTextColor),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPollutant(String name, String desc, String value, Color color, double progress, bool isDark, Color textColor, Color subTextColor) {
    final clampedProgress = progress.clamp(0.0, 1.0);
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name, style: GoogleFonts.outfit(color: textColor, fontWeight: FontWeight.bold, fontSize: 18)),
              Text('$value µg/m³', style: GoogleFonts.outfit(color: color, fontWeight: FontWeight.bold, fontSize: 18)),
            ],
          ),
          const SizedBox(height: 4),
          Text(desc, style: GoogleFonts.outfit(color: subTextColor, fontSize: 14)),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: clampedProgress, 
              backgroundColor: isDark ? Colors.white10 : Colors.black12, 
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }
}
