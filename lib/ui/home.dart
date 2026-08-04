
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:weather/models/city.dart';
import 'package:weather/models/constants.dart';
import 'package:weather/ui/detail_page.dart';
import 'package:weather/widgets/weather_item.dart';

class Home extends StatefulWidget {
  final String city;

  const Home({Key? key, required this.city}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Constants myConstants = Constants();

  //initiatilization
  int temperature = 0;
  int maxTemp = 0;
  String weatherStateName = 'Loading..';
  int humidity = 0;
  int windSpeed = 0;

  var currentDate = 'Loading..';
  String imageUrl = '';
  String location = 'Pune'; //

  //get the cities and selected cities data
  var selectedCities = City.getSelectedCities();
  List<String> cities = ['Pune'];

  List consolidatedWeatherList = []; //To hold our weather data after api call
  bool isLoading = true;
  //Api calls url
  // String searchLocationUrl = 'https://www.metaweather.com/api/location/search/?query='; //To get the woeid
  // String searchWeatherUrl = 'https://www.metaweather.com/api/location/'; //to get weather details using the woeid
  final String apiKey = "3d003ba0fcc59fb057abedf5e8136857";

  String weatherUrl = "https://api.openweathermap.org/data/2.5/weather";
  String forecastUrl = "https://api.openweathermap.org/data/2.5/forecast";
  //Get the Where on earth id
  // void fetchLocation(String location) async{
  //   var searchResult = await http.get(Uri.parse(searchLocationUrl + location));
  //   var result = json.decode(searchResult.body)[0];
  //   setState(() {
  //     woeid = result['woeid'];
  //   });
  // }

  Future<void> fetchWeatherData() async {
    try {
      final response = await http
          .get(
        Uri.parse(
          "$weatherUrl?q=$location,IN&appid=$apiKey&units=metric",
        ),
      )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body);

        setState(() {
          temperature = result["main"]["temp"].round();
          maxTemp = result["main"]["temp_max"].round();
          humidity = result["main"]["humidity"];
          windSpeed = result["wind"]["speed"].round();
          weatherStateName = result["weather"][0]["main"];
          imageUrl = getWeatherImage(weatherStateName);
          isLoading = false;
        });
      }
    } catch (e) {
      debugPrint("Weather Error: $e");

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("No Internet Connection"),
        ),
      );
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> fetchForecast() async {
    try {
      final response = await http
          .get(
        Uri.parse(
          "$forecastUrl?q=$location,IN&appid=$apiKey&units=metric",
        ),
      )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body);

        List dailyForecast = [];

        for (int i = 0; i < result["list"].length; i += 8) {
          dailyForecast.add(result["list"][i]);
        }

        setState(() {
          consolidatedWeatherList = dailyForecast;
        });
      }
    } catch (e) {
      debugPrint("Forecast Error: $e");

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Unable to fetch forecast. Check your internet."),
        ),
      );
    }
  }

  Future<void> loadSelectedCities() async {
    setState(() {
      selectedCities = City.getSelectedCities();
      cities = selectedCities.map((e) => e.city).toList();

      if (cities.isNotEmpty) {
        location = cities.first;
      }
    });

    await fetchWeatherData();
    await fetchForecast();
  }



  String getWeatherImage(String weather) {
    switch (weather.toLowerCase()) {
      case "clear":
        return "clear";

      case "clouds":
        return "heavycloud";

      case "rain":
        return "heavyrain";

      case "drizzle":
        return "lightrain";

      case "thunderstorm":
        return "thunderstorm";

      case "snow":
        return "snow";

      case "mist":
      case "fog":
      case "haze":
      case "smoke":
        return "lightcloud";

      default:
        return "clear";
    }
  }









  @override
  void initState() {
    super.initState();

    currentDate =
        DateFormat('EEEE, d MMMM').format(DateTime.now());
    location = widget.city;

    selectedCities = City.getSelectedCities();

    cities.clear();

    for (var city in selectedCities) {
      cities.add(city.city);
    }

    if (!cities.contains(location)) {
      cities.insert(0, location);
    }

    fetchWeatherData();
    fetchForecast();
  }

  //Create a shader linear gradient
  final Shader linearGradient = const LinearGradient(colors: <Color>[
    Color(0xffABCFF2), Color(0xff9AC6F3)
  ],).createShader(const Rect.fromLTWH(0.0, 0.0, 200.0, 70.0));

  @override
  Widget build(BuildContext context) {
    //Create a size variable for the mdeia query
    Size size = MediaQuery.of(context).size;

    if (isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        titleSpacing: 0,
        backgroundColor: Colors.white,
        elevation: 0.0,
        title: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          width: size.width,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              //Our profile image
              ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(10)),
                child: Image.asset('assets/profile.png', width: 40, height: 40,),
              ),
              //our location dropdown
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset('assets/pin.png', width: 20,),
                  const SizedBox(width: 4),

                  DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: location,
                      icon: const Icon(Icons.keyboard_arrow_down),

                      items: cities.map((String city) {
                        return DropdownMenuItem<String>(
                          value: city,
                          child: Text(city),
                        );
                      }).toList(),

                      onChanged: (String? newValue) async {
                        if (newValue == null) return;

                        setState(() {
                          isLoading = true;
                          location = newValue;
                        });

                        await fetchWeatherData();
                        await fetchForecast();

                        setState(() {
                          isLoading = false;
                        });
                      },
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(location, style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 30.0,
            ),),
            Text(currentDate, style: const TextStyle(
              color: Colors.grey,
              fontSize: 16.0,
            ),),
            const SizedBox(
              height: 50,
            ),
            Container(
              width: size.width,
              height: 200,
              decoration: BoxDecoration(
                  color: myConstants.primaryColor,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: myConstants.primaryColor.withOpacity(.5),
                      offset: const Offset(0, 25),
                      blurRadius: 10,
                      spreadRadius: -12,
                    )
                  ]
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    top: -40,
                    left: 20,
                    child: imageUrl == '' ? const Text('') : Image.asset('assets/' + imageUrl + '.png', width: 150,),
                  ),
                  Positioned(

                    bottom: 30,
                    left: 20,
                    child: Text(weatherStateName, style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                    ),),
                  ),
                  Positioned(
                    top: 20,
                    right: 20,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: Text(temperature.toString(), style: TextStyle(
                            fontSize: 80,
                            fontWeight: FontWeight.bold,
                            foreground: Paint()..shader = linearGradient,
                          ),),),
                        Text("o", style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),)
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 50,),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  weatherItem(text: 'Wind Speed', value: windSpeed, unit: 'km/h', imageUrl: 'assets/windspeed.png',),
                  weatherItem(text: 'Humidity', value: humidity, unit: '', imageUrl: 'assets/humidity.png'),
                  weatherItem(
                    text: 'Max Temp',
                    value: maxTemp,
                    unit: '°C',
                    imageUrl: 'assets/max-temp.png',
                  ),                ],
              ),
            ),
            const SizedBox(height: 50,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text('Today', style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),),
                Text('5 Day Forecast', style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                    color: myConstants.primaryColor
                ),),
              ],
            ),
            const SizedBox(height: 20,),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: consolidatedWeatherList.length,
              itemBuilder: (BuildContext context, int index) {
                var item = consolidatedWeatherList[index];

                // Date
                DateTime date =
                DateTime.fromMillisecondsSinceEpoch(item["dt"] * 1000);
                String day = DateFormat("EEE").format(date);

                // Temperature
                int temp = item["main"]["temp"].round();

                // Weather
                String weather = item["weather"][0]["main"];


                String weatherImage = getWeatherImage(weather);
                bool isToday = index == 0;

                return GestureDetector(
                    onTap: () async {

                      final updated = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailPage(
                            consolidateWeatherList: consolidatedWeatherList,
                            selectedId: index,
                            location: location,
                          ),
                        ),
                      );

                      if (updated == true) {
                        await loadSelectedCities();
                      }
                    },

                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  margin: const EdgeInsets.only(
                      right: 20, bottom: 10, top: 10),
                  width: 80,
                  decoration: BoxDecoration(
                    color: isToday
                        ? myConstants.primaryColor
                        : Colors.white,
                    borderRadius:
                    const BorderRadius.all(Radius.circular(10)),
                    boxShadow: [
                      BoxShadow(
                        offset: const Offset(0, 1),
                        blurRadius: 5,
                        color: isToday
                            ? myConstants.primaryColor
                            : Colors.black54.withOpacity(.2),
                      )
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "$temp°C",
                        style: TextStyle(
                          fontSize: 17,
                          color: isToday
                              ? Colors.white
                              : myConstants.primaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Image.asset(
                        "assets/$weatherImage.png",
                        width: 30,
                      ),
                      Text(
                        day,
                        style: TextStyle(
                          fontSize: 17,
                          color: isToday
                              ? Colors.white
                              : myConstants.primaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                )
                );
              },
            ),
          )
          ],
        ),
      ),
    );
  }
}



















