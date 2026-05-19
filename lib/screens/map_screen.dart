import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
    final isDark = provider.isDarkMode;

    final cardBg = isDark ? const Color(0xFF1E1F24).withOpacity(0.9) : Colors.white.withOpacity(0.95);
    final cardBorder = Border.all(color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05));
    final textColor = isDark ? Colors.white : const Color(0xFF0F1014);
    final subTextColor = isDark ? Colors.grey : const Color(0xFF6B7280);
    final shadow = isDark ? <BoxShadow>[] : [
      BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 8))
    ];

    return Scaffold(
      backgroundColor: Colors.transparent, // Background handled by parent main_navigation
      body: Stack(
        children: [
          // Simulated Map Background with a placeholder pattern
          Container(
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF121A2F) : const Color(0xFFE8ECEF),
            ),
            child: Opacity(
              opacity: 0.3,
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 10),
                itemBuilder: (context, index) => Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: isDark ? Colors.blueGrey : Colors.black26, width: 0.5),
                  ),
                ),
              ),
            ),
          ),
          
          // Radar gradient overlay to simulate the map
          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                colors: [
                  Colors.green.withOpacity(0.4),
                  Colors.blue.withOpacity(0.15),
                  Colors.transparent,
                ],
                radius: 0.8,
              ),
            ),
          ),
          
          // Header Controls
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Radar Météo', style: GoogleFonts.outfit(color: textColor, fontSize: 32, fontWeight: FontWeight.bold)),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: cardBg, 
                      borderRadius: BorderRadius.circular(16),
                      border: cardBorder,
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.layers_outlined, color: textColor, size: 20),
                        const SizedBox(width: 8),
                        Text('Précipitations', style: GoogleFonts.outfit(color: textColor, fontWeight: FontWeight.bold, fontSize: 16)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Map Controls & Legend
          Positioned(
            bottom: 40,
            left: 32,
            right: 32,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(24),
                border: cardBorder,
                boxShadow: shadow,
              ),
              child: Row(
                children: [
                  const Icon(Icons.play_circle_fill, color: Colors.amber, size: 48),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Maintenant (14:30)', style: GoogleFonts.outfit(color: textColor, fontWeight: FontWeight.bold, fontSize: 16)),
                            Text('Demain (14:30)', style: GoogleFonts.outfit(color: subTextColor, fontSize: 16)),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: 0.3,
                            backgroundColor: isDark ? Colors.white10 : Colors.black12,
                            valueColor: const AlwaysStoppedAnimation<Color>(Colors.amber),
                            minHeight: 6,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
