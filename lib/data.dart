
const headerImage =
    'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg';
const description =
    'The peaceful spirit of the owl is the foundation of its wisdom. '
    'It is a spirit that has been honed over the ages, and it is one that '
    'can be found in the most unexpected of places.';

class Server {
  static List<DailyForecast> getDailyForecastList() {
    return List.generate(
      7,
      (index) => DailyForecast(
        id: index,
        imageId:
            'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
        highTemp: 70 + index,
        lowTemp: 60 + index,
        description: description,
      ),
    );
  }

  static DailyForecast getDailyForecastById(int id) {
    return getDailyForecastList().firstWhere((df) => df.id == id);
  }
}

class DailyForecast {
  const DailyForecast({
    required this.id,
    required this.imageId,
    required this.highTemp,
    required this.lowTemp,
    required this.description,
  });

  final int id;
  final String imageId;
  final int highTemp;
  final int lowTemp;
  final String description;

  static const List<String> _weekdays = <String>[
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  String getWeekday(int today) {
    final int offset = today + id;
    final int day = offset >= 7 ? offset - 7 : offset;
    return _weekdays[day];
  }

  int getDate(int today) => today + id;
}
