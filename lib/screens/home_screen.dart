import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../services/weather_api.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _weatherApi = WeatherApi();
  final _searchController = TextEditingController();
  
  WeatherModel? _weather;
  bool _isLoading = false;
  String? _errorMessage;

  void _searchWeather() async {
    final city = _searchController.text.trim();
    if (city.isEmpty) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _weather = null;
    });

    try {
      final weather = await _weatherApi.getWeather(city);
      setState(() {
        _weather = weather;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString().replaceAll('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[50],
      appBar: AppBar(
        title: Text(
          'Météo Interactive',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.blueAccent,
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Search Bar
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Rechercher une ville...',
                    hintStyle: GoogleFonts.poppins(),
                    prefixIcon: const Icon(Icons.search, color: Colors.blueAccent),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  ),
                  onSubmitted: (_) => _searchWeather(),
                ),
              ),
              const SizedBox(height: 30),
              
              // Loading
              if (_isLoading)
                const Expanded(
                  child: Center(
                    child: CircularProgressIndicator(color: Colors.blueAccent),
                  ),
                ),
                
              // Error message
              if (_errorMessage != null)
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline, size: 60, color: Colors.redAccent),
                        const SizedBox(height: 10),
                        Text(
                          _errorMessage!,
                          style: GoogleFonts.poppins(fontSize: 18, color: Colors.redAccent),
                        ),
                      ],
                    ),
                  ),
                ),
                
              // Weather Info
              if (_weather != null)
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _weather!.cityName,
                          style: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        Image.network(
                          'https://openweathermap.org/img/wn/${_weather!.iconCode}@4x.png',
                          width: 150,
                          height: 150,
                        ),
                        Text(
                          '${_weather!.temperature.round()}°C',
                          style: GoogleFonts.poppins(fontSize: 64, fontWeight: FontWeight.bold, color: Colors.blueAccent),
                        ),
                        Text(
                          _weather!.description.toUpperCase(),
                          style: GoogleFonts.poppins(fontSize: 20, color: Colors.grey[700]),
                        ),
                        const SizedBox(height: 40),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildWeatherDetail(
                              icon: Icons.water_drop,
                              label: 'Humidité',
                              value: '${_weather!.humidity}%',
                            ),
                            _buildWeatherDetail(
                              icon: Icons.air,
                              label: 'Vent',
                              value: '${_weather!.windSpeed} m/s',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeatherDetail({required IconData icon, required String label, required String value}) {
    return Column(
      children: [
        Icon(icon, size: 30, color: Colors.blueAccent),
        const SizedBox(height: 8),
        Text(label, style: GoogleFonts.poppins(color: Colors.grey[600])),
        const SizedBox(height: 4),
        Text(value, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
