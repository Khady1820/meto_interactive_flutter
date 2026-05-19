import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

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
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Alertes de vigilance', style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: textColor, fontSize: 32)),
                const SizedBox(height: 8),
                Text('Suivez les alertes de vigilance météorologique actives pour votre région.', style: GoogleFonts.outfit(color: subTextColor, fontSize: 16)),
                const SizedBox(height: 40),
                
                Row(
                  children: [
                    Icon(Icons.warning_amber_rounded, color: Colors.redAccent, size: 28),
                    const SizedBox(width: 12),
                    Text('Alertes actives', style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold, color: textColor)),
                  ],
                ),
                const SizedBox(height: 24),
                
                _buildAlertCard('Canicule extrême', 'Jusqu\'à vendredi, 18:00', Colors.red, Icons.warning_amber_rounded, cardBg, shadow, textColor, subTextColor),
                const SizedBox(height: 16),
                _buildAlertCard('Rafales de vent violentes', 'Jusqu\'à demain, 06:00', Colors.orange, Icons.air, cardBg, shadow, textColor, subTextColor),
                const SizedBox(height: 16),
                _buildAlertCard('Précipitations intenses', 'À partir de 22:00 ce soir', Colors.amber, Icons.water_drop_outlined, cardBg, shadow, textColor, subTextColor),
                
                const SizedBox(height: 48),
                
                Text('Historique des alertes (30 derniers jours)', style: GoogleFonts.outfit(color: textColor, fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 24),
                
                _buildPastAlert('Alerte inondation soudaine', '12 Oct - 13 Oct 2023', cardBg, cardBorder, shadow, textColor, subTextColor),
                const SizedBox(height: 12),
                _buildPastAlert('Alerte gel au sol', '05 Oct 2023', cardBg, cardBorder, shadow, textColor, subTextColor),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAlertCard(String title, String subtitle, Color alertColor, IconData icon, Color cardBg, List<BoxShadow> shadow, Color textColor, Color subTextColor) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: alertColor.withOpacity(0.5), width: 2),
        boxShadow: shadow,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: alertColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: alertColor, size: 32),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.outfit(color: textColor, fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(subtitle, style: GoogleFonts.outfit(color: subTextColor, fontSize: 14)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildPastAlert(String title, String date, Color cardBg, BoxBorder border, List<BoxShadow> shadow, Color textColor, Color subTextColor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardBg, 
        borderRadius: BorderRadius.circular(16),
        border: border,
        boxShadow: shadow,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: GoogleFonts.outfit(color: textColor, fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 4),
              Text(date, style: GoogleFonts.outfit(color: subTextColor, fontSize: 14)),
            ],
          ),
          Icon(Icons.arrow_forward_ios_outlined, color: subTextColor, size: 16),
        ],
      ),
    );
  }
}
