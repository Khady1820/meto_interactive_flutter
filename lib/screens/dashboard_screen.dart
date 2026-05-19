import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
    final isDark = provider.isDarkMode;

    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator(color: Colors.amber));
    }

    final data = provider.currentWeather!;

    final cardColor = isDark ? const Color(0xFF16181F) : Colors.white;
    final cardBorder = Border.all(color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05));
    final textColor = isDark ? Colors.white : const Color(0xFF0F1014);
    final subTextColor = isDark ? Colors.grey : const Color(0xFF6B7280);
    final shadow = isDark ? <BoxShadow>[] : [
      BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 8))
    ];
    final badgeBg = isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.03);
    final badgeBorder = Border.all(color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.1));
    final hourlyBg = isDark ? const Color(0xFF1E2028) : const Color(0xFFF0F2F5);

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1300),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Column (60%)
              Expanded(
                flex: 6,
                child: Column(
                  children: [
                    // Main Card
                    Container(
                      padding: const EdgeInsets.all(40),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(24),
                        border: cardBorder,
                        boxShadow: shadow,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('${data.city}, ${data.country == 'Sénégal' ? 'SN' : data.country}', style: GoogleFonts.outfit(fontSize: 36, fontWeight: FontWeight.bold, color: textColor)),
                                  Text('mardi 19 mai 2026', style: GoogleFonts.outfit(color: subTextColor, fontSize: 16)),
                                ],
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                decoration: BoxDecoration(
                                  color: badgeBg,
                                  borderRadius: BorderRadius.circular(20),
                                  border: badgeBorder
                                ),
                                child: Text('Clear sky', style: GoogleFonts.outfit(color: textColor, fontWeight: FontWeight.bold, fontSize: 14)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 48),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('${data.temp}', style: GoogleFonts.outfit(fontSize: 120, fontWeight: FontWeight.bold, color: textColor, height: 1)),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  Text('o', style: GoogleFonts.outfit(fontSize: 24, color: textColor, fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 16),
                                  Text('H: ${data.tempMax}° L: ${data.tempMin}°', style: GoogleFonts.outfit(color: subTextColor, fontSize: 16, fontWeight: FontWeight.bold)),
                                ],
                              ),
                              const Icon(Icons.wb_sunny_outlined, size: 140, color: Colors.amber),
                            ],
                          ),
                          const SizedBox(height: 64),
                          Text('PRÉVISIONS 24 HEURES', style: GoogleFonts.outfit(color: subTextColor, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                          const SizedBox(height: 24),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: List.generate(8, (index) {
                                final hourly = data.hourly[index];
                                return Container(
                                  margin: const EdgeInsets.only(right: 12),
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                                  decoration: BoxDecoration(
                                    color: hourlyBg,
                                    borderRadius: BorderRadius.circular(16),
                                    border: isDark ? null : Border.all(color: Colors.black.withOpacity(0.03)),
                                  ),
                                  child: Column(
                                    children: [
                                      Text(hourly.time, style: GoogleFonts.outfit(color: textColor, fontSize: 14, fontWeight: FontWeight.bold)),
                                      const SizedBox(height: 16),
                                      const Icon(Icons.wb_sunny_outlined, color: Colors.amber, size: 28),
                                      const SizedBox(height: 16),
                                      Text('${hourly.temp}°', style: GoogleFonts.outfit(color: textColor, fontSize: 18, fontWeight: FontWeight.bold)),
                                    ],
                                  ),
                                );
                              }),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 32),
              // Right Column (40%)
              Expanded(
                flex: 4,
                child: Column(
                  children: [
                    _buildRightCard('HUMIDITÉ', '${data.humidity}', '%', data.humidityStatus, Icons.water_drop_outlined, data.humidity / 100, Colors.amber, cardColor, cardBorder, shadow, textColor, subTextColor, isDark),
                    const SizedBox(height: 24),
                    _buildRightCardWind('VENT', '${data.windSpeed}', 'km/h', 'Vent faible à modéré', Icons.air, 'Nord-Ouest (NO)', cardColor, cardBorder, shadow, textColor, subTextColor),
                    const SizedBox(height: 24),
                    _buildRightCard('INDEX UV', '${data.uv}', ' Modéré', data.uvStatus, Icons.wb_sunny_outlined, data.uv / 10, Colors.redAccent, cardColor, cardBorder, shadow, textColor, subTextColor, isDark),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRightCard(String title, String val, String unit, String desc, IconData icon, double progress, Color progColor, Color cardColor, BoxBorder border, List<BoxShadow> shadow, Color textColor, Color subTextColor, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(24),
        border: border,
        boxShadow: shadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: GoogleFonts.outfit(color: subTextColor, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
          const SizedBox(height: 8),
          Icon(icon, color: subTextColor, size: 20),
          const SizedBox(height: 24),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(val, style: GoogleFonts.outfit(color: textColor, fontSize: 56, fontWeight: FontWeight.bold, height: 1)),
              Text(unit, style: GoogleFonts.outfit(color: subTextColor, fontSize: 20, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 24),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress, 
              backgroundColor: isDark ? Colors.white10 : Colors.black12, 
              valueColor: AlwaysStoppedAnimation<Color>(progColor), 
              minHeight: 8
            ),
          ),
          const SizedBox(height: 24),
          Text(desc, style: GoogleFonts.outfit(color: subTextColor, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildRightCardWind(String title, String val, String unit, String desc, IconData icon, String dir, Color cardColor, BoxBorder border, List<BoxShadow> shadow, Color textColor, Color subTextColor) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(24),
        border: border,
        boxShadow: shadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: GoogleFonts.outfit(color: subTextColor, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
          const SizedBox(height: 8),
          Icon(icon, color: subTextColor, size: 20),
          const SizedBox(height: 24),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(val, style: GoogleFonts.outfit(color: textColor, fontSize: 56, fontWeight: FontWeight.bold, height: 1)),
              Text(' $unit', style: GoogleFonts.outfit(color: subTextColor, fontSize: 20, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              const Icon(Icons.navigation, color: Colors.amber, size: 20),
              const SizedBox(width: 8),
              Text(dir, style: GoogleFonts.outfit(color: textColor, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 24),
          Text(desc, style: GoogleFonts.outfit(color: subTextColor, fontSize: 14)),
        ],
      ),
    );
  }
}
