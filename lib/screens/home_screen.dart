import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/constants/constants.dart';
import 'package:weather_app/model/weather_model.dart';
import 'package:weather_app/provider/weather_provider.dart';
import 'package:weather_app/screens/login_screen.dart';
import 'package:weather_app/widget/widgets.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final city = TextEditingController();
  bool isEditing = false;
  FocusNode focus = FocusNode();

  @override
  void initState() {
    focus.addListener(() {
      if (!focus.hasFocus) {
        isEditing = false;
        setState(() {});
      }
    });

    Future.microtask(() {
      Provider.of<WeatherProvider>(
        context,
        listen: false,
      ).fetchWeather("Jakarta");
    });

    super.initState();
  }

  @override
  void dispose() {
    focus.dispose();
    city.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final data = context.watch<WeatherProvider>();

    if (data.loading || data.weather == null) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset("assets/lottie/sun.json", width: 150, height: 100),
              Text(
                "Loading Please Wait",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ],
          ),
        ),
      );
    }

    var weather = data.weather!;
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        if (!isEditing) {
          isEditing = true;
          setState(() {});
        }
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                ),
              ),
              child: Stack(
                children: [
                  Lottie.asset(
                    weather.main == "Rain"
                        ? "assets/lottie/rain.json"
                        : "assets/lottie/clear.json",
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 50),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [
                            Text(
                              "Welcome Guest ",
                              style: TextStyle(fontSize: 20),
                            ),
                            SizedBox(
                              height: 50,
                              child: isEditing
                                  ? SizedBox(
                                      width: 170,
                                      child: TextField(
                                        controller: city,
                                        focusNode: focus,
                                        autofocus: true,
                                        decoration: InputDecoration(
                                          hintText: "Search City",
                                        ),
                                        onSubmitted: (value) {
                                          context
                                              .read<WeatherProvider>()
                                              .fetchWeather(city.text);

                                          city.clear();
                                        },
                                      ),
                                    )
                                  : Align(
                                      alignment: Alignment.center,
                                      child: Icon(Icons.search),
                                    ),
                            ),
                          ],
                        ),

                        Text(Constants.formattedDate),
                        SizedBox(height: 10),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "${weather.tempMax!.toStringAsFixed(0).toString()} C",
                              style: TextStyle(fontSize: 80),
                            ),
                            Text(
                              weather.description ?? "",
                              style: TextStyle(fontSize: 20),
                            ),
                          ],
                        ),
                        _status(weather),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 14,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Today Highlight Region In  ',
                              style: TextStyle(fontSize: 16),
                            ),
                            TextSpan(
                              text: '${weather.cityName}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Widgets.reusableDesc(
                              Icons.water_damage,
                              Icons.waterfall_chart,
                              weather.pressure.toString(),
                              weather.humidity.toString(),
                              "assets/lottie/rainsun.json",
                            ),
                            Widgets.reusableDesc(
                              Icons.wind_power,
                              Icons.speed,
                              weather.gust.toString(),
                              weather.speed.toString(),
                              "assets/lottie/wind.json",
                            ),

                            Widgets.reusableDesc(
                              Icons.arrow_drop_up,
                              Icons.arrow_drop_down,
                              weather.tempMax.toString(),
                              weather.tempMin.toString(),
                              "assets/lottie/thermo.json",
                            ),
                            Container(
                              width: 300,
                              padding: const EdgeInsets.all(10),
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => Login(),
                                    ),
                                  );
                                },
                                child: Text(
                                  "LOGOUT",
                                  style: TextStyle(color: Colors.white),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _status(Weather weather) {
  return Container(
    width: 130,
    decoration: BoxDecoration(
      border: Border.all(width: 1),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Icon(Icons.arrow_drop_up, size: 30),
        Text(weather.humidity!.toStringAsFixed(0).toString()),
        Icon(Icons.arrow_drop_down, size: 30),
        Text(weather.tempMax!.toStringAsFixed(0).toString()),
      ],
    ),
  );
}
