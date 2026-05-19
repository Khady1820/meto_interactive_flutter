import 'dart:math';
import '../models/weather_model.dart';

class MockWeatherApi {
  Future<WeatherModel> getWeather(String cityName) async {
    // Simulation réseau
    await Future.delayed(const Duration(milliseconds: 600));

    int hash = 0;
    final nameClean = cityName.trim().toLowerCase();
    for (int i = 0; i < nameClean.length; i++) {
      hash = nameClean.codeUnitAt(i) + ((hash << 5) - hash);
    }
    hash = hash.abs();

    String profile = 'clear';
    int baseTemp = 20;
    int baseHumidity = 60;
    int windSpeed = 12;
    int windDir = 45;

    if (nameClean.contains('dakar') || nameClean.contains('senegal')) {
        profile = 'clear';
        baseTemp = 31;
        baseHumidity = 73;
        windSpeed = 25;
        windDir = 340;
    } else if (nameClean.contains('paris') || nameClean.contains('france')) {
        profile = 'clouds';
        baseTemp = 24;
        baseHumidity = 64;
        windSpeed = 12;
        windDir = 225;
    } else if (nameClean.contains('london') || nameClean.contains('uk')) {
        profile = 'rain';
        baseTemp = 14;
        baseHumidity = 85;
        windSpeed = 22;
        windDir = 270;
    } else if (nameClean.contains('tokyo') || nameClean.contains('japan')) {
        profile = 'rain';
        baseTemp = 19;
        baseHumidity = 78;
        windSpeed = 15;
        windDir = 90;
    } else if (nameClean.contains('new york') || nameClean.contains('us')) {
        profile = 'clouds';
        baseTemp = 16;
        baseHumidity = 58;
        windSpeed = 18;
        windDir = 315;
    } else {
        const profiles = ['clear', 'clouds', 'rain', 'thunderstorm', 'snow'];
        profile = profiles[hash % profiles.length];
        baseTemp = 5 + (hash % 30);
        baseHumidity = 40 + (hash % 50);
        windSpeed = 5 + (hash % 30);
        windDir = hash % 360;
    }

    int displayTemp = baseTemp;
    int minTemp = displayTemp - 3 - (hash % 4);
    int maxTemp = displayTemp + 3 + (hash % 5);

    String conditionDesc = 'Ciel dégagé';
    if (profile == 'clouds') conditionDesc = 'Partiellement Nuageux';
    else if (profile == 'rain') conditionDesc = 'Averses de pluie';
    else if (profile == 'thunderstorm') conditionDesc = 'Orages modérés';
    else if (profile == 'snow') conditionDesc = 'Chutes de neige';

    final hourlyForecast = <HourlyForecast>[];
    final startHour = DateTime.now().hour;
    for (int i = 0; i < 8; i++) {
        int h = (startHour + i * 3) % 24;
        String hourString = '${h.toString().padLeft(2, '0')}:00';
        int tempOffset = (sin((i / 8) * pi * 2 - pi/2) * 4).round();
        hourlyForecast.add(HourlyForecast(
            time: hourString,
            temp: displayTemp + tempOffset,
            profile: profile
        ));
    }

    final daysOfWeek = ['Lundi', 'Mardi', 'Mercredi', 'Jeudi', 'Vendredi', 'Samedi', 'Dimanche'];
    int currentDayIndex = DateTime.now().weekday - 1;
    final dailyForecast = <DailyForecast>[];

    for (int i = 0; i < 7; i++) {
        String dayName = daysOfWeek[(currentDayIndex + i + 7) % 7];
        String dateStr = '${24 + i} Oct';
        int dayHash = hash + i;
        
        const dailyProfiles = ['clear', 'clouds', 'rain', 'thunderstorm', 'snow'];
        String dayProfile = i == 0 ? profile : dailyProfiles[dayHash % dailyProfiles.length];
        
        String dayDesc = 'Ciel dégagé';
        if (dayProfile == 'clouds') dayDesc = 'Partiellement Nuageux';
        else if (dayProfile == 'rain') dayDesc = 'Pluie Légère';
        else if (dayProfile == 'thunderstorm') dayDesc = 'Orages forts';
        else if (dayProfile == 'snow') dayDesc = 'Neige Fondante';

        int dayTemp = displayTemp + (sin(i) * 3).round();
        int rainProb = dayProfile == 'clear' ? 0 : (dayProfile == 'clouds' ? 15 : (dayProfile == 'snow' ? 40 : 80));

        dailyForecast.add(DailyForecast(
            day: i == 0 ? "Aujourd'hui" : dayName,
            date: dateStr,
            profile: dayProfile,
            desc: dayDesc,
            rainProbability: rainProb,
            max: dayTemp + 2,
            min: dayTemp - 4
        ));
    }

    int uvVal = 1 + (hash % 10);
    String uvStatus = 'Faible';
    if (uvVal > 2) uvStatus = 'Modéré';
    if (uvVal > 5) uvStatus = 'Élevé';
    if (uvVal > 7) uvStatus = 'Très Élevé';

    int pressureVal = 990 + (hash % 40);
    String pressureStatus = 'Stable depuis 3h';
    if (pressureVal < 1008) pressureStatus = 'Dépression active';
    if (pressureVal > 1018) pressureStatus = 'Anticyclone stable';

    int aqiVal = 15 + (hash % 120);
    String aqiText = 'Bon';
    String aqiDescText = 'La qualité de l\'air est excellente. Idéal pour les activités extérieures.';
    String aqiColorClass = 'aqi-good';
    if (aqiVal > 50) {
        aqiText = 'Modéré';
        aqiDescText = 'La qualité de l\'air est acceptable, mais certaines personnes sensibles devraient limiter leurs efforts.';
        aqiColorClass = 'aqi-moderate';
    }
    if (aqiVal > 100) {
        aqiText = 'Médiocre';
        aqiDescText = 'La pollution de l\'air est élevée. Il est déconseillé de faire du sport en plein air.';
        aqiColorClass = 'aqi-poor';
    }

    String country = 'France';
    if(nameClean.contains('dakar')) country = 'Sénégal';
    else if(nameClean.contains('tokyo')) country = 'Japon';
    else if(nameClean.contains('london')) country = 'Royaume-Uni';
    else if(nameClean.contains('new york')) country = 'États-Unis';
    else {
      // capitalize first letter for generic country fallback
      country = cityName.isNotEmpty ? cityName[0].toUpperCase() + cityName.substring(1) : 'Inconnu';
    }

    return WeatherModel(
        city: cityName.isNotEmpty ? cityName[0].toUpperCase() + cityName.substring(1) : cityName,
        country: country,
        profile: profile,
        temp: displayTemp,
        tempMax: maxTemp,
        tempMin: minTemp,
        desc: conditionDesc,
        humidity: baseHumidity,
        humidityStatus: baseHumidity > 70 ? 'Humidité élevée, moite' : 'Humidité idéale confortable',
        windSpeed: windSpeed,
        windDirection: windDir,
        uv: uvVal,
        uvStatus: uvStatus,
        pressure: pressureVal,
        pressureStatus: pressureStatus,
        aqi: aqiVal,
        aqiBadge: aqiText,
        aqiBadgeClass: aqiColorClass,
        aqiDesc: aqiDescText,
        hourly: hourlyForecast,
        daily: dailyForecast
    );
  }
}
