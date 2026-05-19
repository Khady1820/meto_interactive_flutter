import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class LocationsScreen extends StatelessWidget {
  const LocationsScreen({super.key});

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
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Mes villes favoris', style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: textColor, fontSize: 32)),
                const SizedBox(height: 8),
                Text('Suivez vos villes préférées et vos recherches récentes à travers le monde.', style: GoogleFonts.outfit(color: subTextColor, fontSize: 16)),
                const SizedBox(height: 40),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.star_outline, color: textColor),
                        const SizedBox(width: 12),
                        Text('Favoris', style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold, color: textColor)),
                      ],
                    ),
                    Text('Modifier la liste', style: GoogleFonts.outfit(color: Colors.amber, fontSize: 16, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 24),
                
                GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 24,
                  mainAxisSpacing: 24,
                  childAspectRatio: 1.4,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    _buildFavoriteCard('Paris', 'France', '24°', 'Ciel dégagé', Icons.wb_sunny_outlined, Colors.amber, cardBg, cardBorder, shadow, textColor, subTextColor),
                    _buildFavoriteCard('Tokyo', 'Japon', '19°', 'Averses de pluie', Icons.water_drop_outlined, Colors.blue, cardBg, cardBorder, shadow, textColor, subTextColor),
                    _buildFavoriteCard('New York', 'États-Unis', '16°', 'Partiellement Nuageux', Icons.cloud_outlined, Colors.grey, cardBg, cardBorder, shadow, textColor, subTextColor),
                    _buildAddCityCard(isDark, textColor),
                  ],
                ),
                
                const SizedBox(height: 56),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.history, color: textColor),
                        const SizedBox(width: 12),
                        Text('Historique récent', style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold, color: textColor)),
                      ],
                    ),
                    Text('Tout effacer', style: GoogleFonts.outfit(color: subTextColor, fontSize: 16, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 24),
                
                _buildRecentTile('Londres', 'Hier, 14:30', '14°', Icons.wb_sunny_outlined, Colors.amber, cardBg, cardBorder, shadow, textColor, subTextColor, isDark),
                _buildRecentTile('Sydney', 'Hier, 11:15', '28°', Icons.wb_sunny_outlined, Colors.amber, cardBg, cardBorder, shadow, textColor, subTextColor, isDark),
                _buildRecentTile('Berlin', 'Il y a 2 jours', '2°', Icons.ac_unit_outlined, Colors.lightBlue, cardBg, cardBorder, shadow, textColor, subTextColor, isDark),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFavoriteCard(String city, String country, String temp, String condition, IconData icon, Color iconColor, Color cardBg, BoxBorder border, List<BoxShadow> shadow, Color textColor, Color subTextColor) {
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
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(city, style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold, color: textColor)),
              Icon(Icons.favorite, color: Colors.amber, size: 24),
            ],
          ),
          Text(country, style: GoogleFonts.outfit(fontSize: 14, color: subTextColor)),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, color: iconColor, size: 36),
                  const SizedBox(height: 8),
                  Text(condition, style: GoogleFonts.outfit(fontSize: 14, color: subTextColor)),
                ],
              ),
              Text(temp, style: GoogleFonts.outfit(fontSize: 48, fontWeight: FontWeight.bold, color: textColor, height: 1)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAddCityCard(bool isDark, Color textColor) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.15) : Colors.black.withOpacity(0.15), 
          style: BorderStyle.solid, 
          width: 2
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.add_circle_outline, color: isDark ? Colors.white70 : Colors.black54, size: 40),
          const SizedBox(height: 16),
          Text('Ajouter une ville', style: GoogleFonts.outfit(color: isDark ? Colors.white70 : Colors.black54, fontSize: 18, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildRecentTile(String city, String time, String temp, IconData icon, Color iconColor, Color cardBg, BoxBorder border, List<BoxShadow> shadow, Color textColor, Color subTextColor, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
        border: border,
        boxShadow: shadow,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.03),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(city, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: textColor, fontSize: 18)),
                const SizedBox(height: 4),
                Text(time, style: GoogleFonts.outfit(color: subTextColor, fontSize: 14)),
              ],
            ),
          ),
          Text(temp, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: textColor, fontSize: 24)),
        ],
      ),
    );
  }
}
