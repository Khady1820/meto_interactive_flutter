import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import 'dashboard_screen.dart';
import 'locations_screen.dart';
import 'map_screen.dart';
import 'air_quality_screen.dart';
import 'alerts_screen.dart';
import 'comparison_screen.dart';
import 'forecast_screen.dart';
import 'settings_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const LocationsScreen(),
    const ForecastScreen(),
    const ComparisonScreen(),
    const MapScreen(),
    const AirQualityScreen(),
    const AlertsScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
    final isDark = provider.isDarkMode;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1014) : const Color(0xFFF4F6F9),
      body: Column(
        children: [
          // Top Navigation Bar (Desktop Style)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF15171E) : Colors.white,
              border: Border(bottom: BorderSide(color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05))),
              boxShadow: isDark ? [] : [
                BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))
              ],
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  // Logo
                  Row(
                    children: [
                      const Icon(Icons.wb_sunny_outlined, color: Colors.amber, size: 32),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Météo', style: GoogleFonts.outfit(color: isDark ? Colors.white : const Color(0xFF0F1014), fontSize: 22, fontWeight: FontWeight.bold, height: 1)),
                          Text('Interactive', style: GoogleFonts.outfit(color: isDark ? Colors.grey : const Color(0xFF6B7280), fontSize: 16, height: 1)),
                        ],
                      ),
                    ],
                  ),
                  
                  const SizedBox(width: 48),
                  
                  // Navigation Links
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildNavItem('Météo', 0),
                      _buildNavItem('Favoris', 1),
                      _buildNavItem('Prévisions', 2),
                      _buildNavItem('Comparaison', 3),
                      _buildNavItem('Cartes', 4),
                      _buildNavItem('Qualité de l\'Air', 5),
                      _buildNavItem('Alertes', 6, badge: '3'),
                    ],
                  ),
                  
                  const SizedBox(width: 48),
                  
                  // Search and Icons
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 250,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF1E2028) : const Color(0xFFF0F2F5),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05)),
                        ),
                        child: TextField(
                          style: GoogleFonts.outfit(color: isDark ? Colors.white : const Color(0xFF0F1014), fontSize: 14),
                          decoration: InputDecoration(
                            icon: const Icon(Icons.search, color: Colors.grey, size: 18),
                            hintText: 'Rechercher une ville...',
                            hintStyle: GoogleFonts.outfit(color: Colors.grey, fontSize: 14),
                            border: InputBorder.none,
                            isDense: true,
                          ),
                          onSubmitted: (value) {
                            if (value.trim().isNotEmpty) {
                              context.read<WeatherProvider>().fetchWeather(value.trim());
                              setState(() => _currentIndex = 0); // Retour au dashboard
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 16),
                      IconButton(icon: Icon(Icons.my_location, color: isDark ? Colors.grey : const Color(0xFF6B7280), size: 22), onPressed: () {}),
                      IconButton(icon: Icon(Icons.settings, color: isDark ? Colors.grey : const Color(0xFF6B7280), size: 22), onPressed: () => setState(() => _currentIndex = 7)),
                      IconButton(icon: Icon(Icons.person_outline, color: isDark ? Colors.grey : const Color(0xFF6B7280), size: 22), onPressed: () {}),
                    ],
                  ),
                ],
              ),
            ),
          ),
          
          // Main Content Area
          Expanded(
            child: _screens[_currentIndex],
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(String title, int index, {String? badge}) {
    final provider = context.watch<WeatherProvider>();
    final isDark = provider.isDarkMode;
    final isActive = _currentIndex == index;
    return InkWell(
      onTap: () => setState(() => _currentIndex = index),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: isActive 
              ? (isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05)) 
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Text(title, style: GoogleFonts.outfit(
              color: isActive 
                  ? (isDark ? Colors.white : const Color(0xFF0F1014)) 
                  : (isDark ? Colors.grey : const Color(0xFF6B7280)),
              fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
              fontSize: 15,
            )),
            if (badge != null) ...[
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                child: Text(badge, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
