class WeatherModel {
  final String cityName;
  final double temperature;
  final String description;
  final String iconUrl;

  WeatherModel({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.iconUrl,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['name'] ?? 'Desconocido',
      temperature: (json['main']['temp'] as num?)?.toDouble() ?? 0.0,
      description: json['weather']?[0]?['description'] ?? 'Sin descripción',
      iconUrl:
          'https://openweathermap.org/img/wn/${json['weather']?[0]?['icon'] ?? '01d'}@2x.png',
    );
  }
}
