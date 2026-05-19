import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../models/weather_model.dart';

class ForecastScreen extends StatelessWidget {
  const ForecastScreen({super.key});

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
                Text('Prévisions sur 7 jours', style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: textColor, fontSize: 32)),
                const SizedBox(height: 8),
                Text('Tendances de température et prévisions météo détaillées pour ${data.city}.', style: GoogleFonts.outfit(color: subTextColor, fontSize: 16)),
                const SizedBox(height: 40),
                
                // Trend card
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
                      Text('Tendance de Température', style: GoogleFonts.outfit(color: textColor, fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 40),
                      Container(
                        height: 180,
                        decoration: BoxDecoration(
                          border: Border(bottom: BorderSide(color: isDark ? Colors.white10 : Colors.black12))
                        ),
                        child: CustomPaint(
                          size: const Size(double.infinity, 180),
                          painter: TemperatureTrendPainter(data.daily, isDark),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: data.daily.map((d) => Text(d.day.substring(0, 3).toUpperCase(), style: GoogleFonts.outfit(color: subTextColor, fontSize: 14, fontWeight: FontWeight.bold))).toList(),
                      )
                    ],
                  ),
                ),
                
                const SizedBox(height: 48),
                Text('Prévisions quotidiennes', style: GoogleFonts.outfit(color: textColor, fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 24),
                
                // Forecast list
                Column(
                  children: data.daily.map((dayForecast) {
                    IconData weatherIcon = Icons.wb_sunny_outlined;
                    Color iconColor = Colors.amber;

                    if (dayForecast.desc.toLowerCase().contains('pluie') || dayForecast.desc.toLowerCase().contains('averse')) {
                      weatherIcon = Icons.water_drop_outlined;
                      iconColor = Colors.blue;
                    } else if (dayForecast.desc.toLowerCase().contains('nuage') || dayForecast.desc.toLowerCase().contains('couvert')) {
                      weatherIcon = Icons.cloud_outlined;
                      iconColor = Colors.blueGrey;
                    }

                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: cardBg, 
                        borderRadius: BorderRadius.circular(20),
                        border: cardBorder,
                        boxShadow: shadow,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(dayForecast.day, style: GoogleFonts.outfit(color: textColor, fontWeight: FontWeight.bold, fontSize: 18)),
                                const SizedBox(height: 4),
                                Text(dayForecast.date, style: GoogleFonts.outfit(color: subTextColor, fontSize: 14)),
                              ],
                            ),
                          ),
                          Icon(weatherIcon, color: iconColor, size: 28),
                          const SizedBox(width: 24),
                          Expanded(
                            flex: 4,
                            child: Row(
                              children: [
                                Text(dayForecast.desc, style: GoogleFonts.outfit(color: textColor, fontSize: 16, fontWeight: FontWeight.w500)),
                                if (dayForecast.rainProbability > 0) ...[
                                  const SizedBox(width: 8),
                                  Text('(${dayForecast.rainProbability}%)', style: GoogleFonts.outfit(color: Colors.blueAccent, fontSize: 14, fontWeight: FontWeight.bold)),
                                ]
                              ],
                            ),
                          ),
                          Text('${dayForecast.max}° / ${dayForecast.min}°', style: GoogleFonts.outfit(color: textColor, fontWeight: FontWeight.bold, fontSize: 20)),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class TemperatureTrendPainter extends CustomPainter {
  final List<DailyForecast> daily;
  final bool isDark;

  TemperatureTrendPainter(this.daily, this.isDark);

  @override
  void paint(Canvas canvas, Size size) {
    if (daily.isEmpty) return;

    final paintLine = Paint()
      ..color = Colors.amber
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    final paintFill = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.amber.withOpacity(0.3), Colors.amber.withOpacity(0.0)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final paintPoints = Paint()
      ..color = isDark ? const Color(0xFF16181F) : Colors.white
      ..style = PaintingStyle.fill;

    final paintPointsBorder = Paint()
      ..color = Colors.amber
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
    );

    final maxTemp = daily.map((d) => d.max).reduce((a, b) => a > b ? a : b);
    final minTemp = daily.map((d) => d.max).reduce((a, b) => a < b ? a : b);
    final tempRange = (maxTemp - minTemp) == 0 ? 1 : (maxTemp - minTemp);

    final double stepX = size.width / (daily.length - 1);
    final points = <Offset>[];

    for (int i = 0; i < daily.length; i++) {
      final double x = i * stepX;
      // Map temperature range to y position (margin 30px top and bottom)
      final double normalizedY = (daily[i].max - minTemp) / tempRange;
      final double y = size.height - 30 - (normalizedY * (size.height - 60));
      points.add(Offset(x, y));
    }

    // Path for filling
    final fillPath = Path()
      ..moveTo(0, size.height);
    for (int i = 0; i < points.length; i++) {
      fillPath.lineTo(points[i].dx, points[i].dy);
    }
    fillPath.lineTo(size.width, size.height);
    fillPath.close();
    canvas.drawPath(fillPath, paintFill);

    // Path for line
    final linePath = Path()
      ..moveTo(points[0].dx, points[0].dy);
    for (int i = 1; i < points.length; i++) {
      linePath.lineTo(points[i].dx, points[i].dy);
    }
    canvas.drawPath(linePath, paintLine);

    // Draw points and values
    for (int i = 0; i < points.length; i++) {
      canvas.drawCircle(points[i], 6, paintPoints);
      canvas.drawCircle(points[i], 6, paintPointsBorder);

      // Draw Temp Text
      textPainter.text = TextSpan(
        text: '${daily[i].max}°',
        style: GoogleFonts.outfit(color: isDark ? Colors.white : const Color(0xFF0F1014), fontSize: 14, fontWeight: FontWeight.bold),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(points[i].dx - textPainter.width / 2, points[i].dy - 28));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
