import 'package:flutter/material.dart';

void main() {
  runApp(HorizonsApp());
}

// TODO: Add a real image.
const String headerImage = 'https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1770&q=80';


class HorizonsApp extends StatelessWidget {
  HorizonsApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // This is the theme of your application.
      theme: ThemeData.dark(),
      // Scrolling in Flutter behaves differently depending on the
      // ScrollBehavior. By default, ScrollBehavior changes this scrolling
      // on the current platform. For the purposes of this scrolling
      // workshop, we're using a custom ScrollBehavior so that the
      // experience is the same for everyone - regardless of the
      // platform they are using.
      scrollBehavior: const ConstantScrollBehavior(),
      title: 'Horizons Weather',
      home: Scaffold(
        body: CustomScrollView(
          slivers: <Widget>[
            SliverAppBar(
              pinned: true,
              stretch: true,
      onStretchTrigger: () async {
        //Server.getMore
        print('Load more data!');
      },
      backgroundColor: Colors.teal[800]!,
      expandedHeight: 200.0,
      flexibleSpace: FlexibleSpaceBar(
        // TODO: Explore StretchModes
        title: Text('Horizons'),
        stretchModes: [
          StretchMode.zoomBackground,
          StretchMode.blurBackground,
          StretchMode.fadeTitle,
        ],
        background: DecoratedBox(
          position: DecorationPosition.foreground,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.center,
              colors: <Color>[Colors.teal[800]!,
              Colors.transparent],
            ),
          ),
          child: Image.network(
            headerImage,
            fit: BoxFit.cover,
          ),
        ),
      ),
            ),
            WeeklyForecastList(),
          ],
        ),
      )
    );
  }
}

class WeeklyForecastList extends StatelessWidget {
  const WeeklyForecastList({Key? key}) : super(key: key);
   @override
   Widget build(BuildContext context) {
     final DateTime currentTime = DateTime.now();
     final TextTheme textTheme = Theme.of(context).textTheme;
 
     return SliverList(
       delegate: SliverChildBuilderDelegate(
         (BuildContext context, int index) {
           final DailyForecast dailyForecast = 
           Server.getDailyForecastById(index);
           return Card(
             child: Row(
               crossAxisAlignment: CrossAxisAlignment.center,
               children: <Widget>[
                 Flexible(
                   flex: 2,
                   child: SizedBox(
                     height: 200.0,
                     child: Stack(
                       fit: StackFit.expand,
                       children: <Widget>[
                         DecoratedBox(
                           position: DecorationPosition.foreground,
                           decoration: BoxDecoration(
                             gradient: RadialGradient(
                               colors: <Color>[
                                 Colors.grey[800]!,
                                 Colors.transparent
                               ],
                             ),
                           ),
                           child: Image.network(
                             dailyForecast.imageId,
                             fit: BoxFit.cover,
                           ),
                         ),
                         Center(
                           child: Text(
                             dailyForecast.getDate(currentTime.day).toString(),
                             style: textTheme.displayMedium!,
                           ),
                         ),
                       ],
                     ),
                   ),
                 ),
                 Expanded(
                   flex: 3,
                   child: Padding(
                     padding: const EdgeInsets.all(20.0),
                     child: Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: <Widget>[
                         Text(
                           dailyForecast.getWeekday(currentTime.weekday),
                           style: textTheme.headlineMedium!,
                         ),
                         SizedBox(height: 10.0),
                         Text(dailyForecast.description),
                       ],
                     ),
                   ),
                 ),
                 Flexible(
                   flex: 1,
                   child: Padding(
                     padding: EdgeInsets.all(16.0),
                     child: Text(
                       '${dailyForecast.highTemp} | ${dailyForecast.lowTemp} F',
                       style: textTheme.titleMedium!,
                     ),
                   ),
                 ),
               ],
             ),
           );
         },
         childCount: 7,
       ),
     );
   }
}

class ConstantScrollBehavior extends ScrollBehavior {
  const ConstantScrollBehavior();

  @override
  Widget buildOverscrollIndicator(
      BuildContext context, Widget child, ScrollableDetails details) =>
      child;
}

// Backend-related classes

class Server {
  static final _forecasts = <DailyForecast>[
    DailyForecast(
      id: 0,
      imageId: 'https://images.unsplash.com/photo-1566073771259-6a8506099945?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1770&q=80',
      highTemp: 73,
      lowTemp: 52,
      description:
          'Partly cloudy in the morning, with sun appearing in the afternoon.',
    ),
    DailyForecast(
      id: 1,
      imageId: 'https://images.unsplash.com/photo-1499750310107-5fef28a66643?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1770&q=80',
      highTemp: 70,
      lowTemp: 50,
      description: 'Similar to the previous day.',
    ),
    DailyForecast(
      id: 2,
      imageId: 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1770&q=80',
      highTemp: 71,
      lowTemp: 55,
      description: 'A bit of a warm day.',
    ),
    DailyForecast(
      id: 3,
      imageId: 'https://images.unsplash.com/photo-1505826759037-406b40feb4cd?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1770&q=80',
      highTemp: 65,
      lowTemp: 48,
      description: 'A cool day.',
    ),
    DailyForecast(
      id: 4,
      imageId: 'https://images.unsplash.com/photo-1530789253388-582c481c54b0?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1770&q=80',
      highTemp: 80,
      lowTemp: 65,
      description: 'A hot day!',
    ),
    DailyForecast(
      id: 5,
      imageId: 'https://images.unsplash.com/photo-1517760444937-f6397edcbbcd?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1770&q=80',
      highTemp: 75,
      lowTemp: 58,
      description: 'A pleasant day.',
    ),
    DailyForecast(
      id: 6,
      imageId: 'https://images.unsplash.com/photo-1473625247510-8ceb1760943f?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1770&q=80',
      highTemp: 72,
      lowTemp: 54,
      description: 'Another nice day.',
    ),
  ];

  static DailyForecast getDailyForecastByID(int id) {
    assert(id >= 0 && id <= 6);
    return _forecasts[id];
  }

  static DailyForecast getDailyForecastById(int index) => _forecasts[index];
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
    final int offset = today - 1;
    final int day = (id + offset) % 7;
    return _weekdays[day];
  }

  int getDate(int today) => today + id;
}
