class WeatherModel {
  final String city;
  final String country;
  final String profile;
  final int temp;
  final int tempMax;
  final int tempMin;
  final String desc;
  final int humidity;
  final String humidityStatus;
  final int windSpeed;
  final int windDirection;
  final int uv;
  final String uvStatus;
  final int pressure;
  final String pressureStatus;
  final int aqi;
  final String aqiBadge;
  final String aqiBadgeClass;
  final String aqiDesc;
  final List<HourlyForecast> hourly;
  final List<DailyForecast> daily;

  WeatherModel({
    required this.city,
    required this.country,
    required this.profile,
    required this.temp,
    required this.tempMax,
    required this.tempMin,
    required this.desc,
    required this.humidity,
    required this.humidityStatus,
    required this.windSpeed,
    required this.windDirection,
    required this.uv,
    required this.uvStatus,
    required this.pressure,
    required this.pressureStatus,
    required this.aqi,
    required this.aqiBadge,
    required this.aqiBadgeClass,
    required this.aqiDesc,
    required this.hourly,
    required this.daily,
  });
}

class HourlyForecast {
  final String time;
  final int temp;
  final String profile;

  HourlyForecast({required this.time, required this.temp, required this.profile});
}

class DailyForecast {
  final String day;
  final String date;
  final String profile;
  final String desc;
  final int rainProbability;
  final int max;
  final int min;

  DailyForecast({
    required this.day,
    required this.date,
    required this.profile,
    required this.desc,
    required this.rainProbability,
    required this.max,
    required this.min,
  });
}
