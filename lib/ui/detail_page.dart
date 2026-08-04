
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather/models/constants.dart';
import 'package:weather/widgets/weather_item.dart';
import 'package:weather/ui/city_selection.dart';
class DetailPage extends StatefulWidget {
  final List consolidateWeatherList;
  final int selectedId;
  final String location;

  const DetailPage({
    Key? key,
    required this.consolidateWeatherList,
    required this.selectedId,
    required this.location,
  }) : super(key: key);

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
late int selectedIndex;

@override
void initState() {
super.initState();
selectedIndex = widget.selectedId;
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
Widget build(BuildContext context) {
Constants myConstants = Constants();

Size size = MediaQuery.of(context).size;

final Shader linearGradient = const LinearGradient(
colors: [
Color(0xffABCFF2),
Color(0xff9AC6F3),
],
).createShader(
const Rect.fromLTWH(0, 0, 200, 70),
);

var weatherData = widget.consolidateWeatherList[selectedIndex];

DateTime date = DateTime.fromMillisecondsSinceEpoch(
weatherData["dt"] * 1000,
);

String weather =
weatherData["weather"][0]["main"];

String image =
getWeatherImage(weather);

int temp =
weatherData["main"]["temp"].round();

int humidity =
weatherData["main"]["humidity"];

int wind =
weatherData["wind"]["speed"].round();

int maxTemp =
weatherData["main"]["temp_max"].round();

return Scaffold(
backgroundColor: const Color(0xffA9C8F8),

appBar: AppBar(
elevation: 0,
backgroundColor: const Color(0xffA9C8F8),

leading: const BackButton(
color: Colors.white,
),

centerTitle: true,

title: Text(
widget.location,
style: const TextStyle(
color: Colors.white,
fontWeight: FontWeight.bold,
),
),

    actions: [
IconButton(
icon: const Icon(Icons.settings),
  onPressed: () async {
    final updated = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const CitySelection(),
      ),
    );

    if (updated == true) {
      Navigator.pop(context, true);
    }
  },
),
    ],
),
body: SingleChildScrollView(
child: Column(
children: [

const SizedBox(height: 15),

// ==========================
// TOP HORIZONTAL FORECAST
// ==========================

SizedBox(
height: 120,
child: ListView.builder(
scrollDirection: Axis.horizontal,
padding: const EdgeInsets.symmetric(horizontal: 15),
itemCount: widget.consolidateWeatherList.length,
itemBuilder: (context, index) {

var item = widget.consolidateWeatherList[index];

DateTime d = DateTime.fromMillisecondsSinceEpoch(
item["dt"] * 1000);

String day = DateFormat("EEE").format(d);

int t = item["main"]["temp"].round();

String weather =
item["weather"][0]["main"];

String img =
getWeatherImage(weather);

bool selected =
index == selectedIndex;

return GestureDetector(

onTap: () {
setState(() {
selectedIndex = index;
});
},

child: Container(

width: 75,

margin:
const EdgeInsets.only(right: 12),

decoration: BoxDecoration(

color: selected
? Colors.white
: Colors.white24,

borderRadius:
BorderRadius.circular(15),

),

child: Column(

mainAxisAlignment:
MainAxisAlignment.spaceEvenly,

children: [

Text(
"$t°C",
style: TextStyle(
color: selected
? Colors.blue
: Colors.white,
fontWeight:
FontWeight.bold,
),
),

Image.asset(
"assets/$img.png",
width: 40,
),

Text(
day,
style: TextStyle(
color: selected
? Colors.blue
: Colors.white,
),
),
],
),
),
);
},
),
),

const SizedBox(height: 25),

// ==========================
// MAIN WEATHER CARD
// ==========================

Container(
margin:
const EdgeInsets.symmetric(horizontal: 18),

height: 270,

decoration: BoxDecoration(

gradient: const LinearGradient(

begin: Alignment.topLeft,

end: Alignment.bottomRight,

colors: [

Color(0xff6BB7FF),

Color(0xff4A90E2),

],
),

borderRadius:
BorderRadius.circular(20),

boxShadow: [

BoxShadow(

color: Colors.blue.withOpacity(.25),

blurRadius: 20,

offset: const Offset(0, 12),

),

],
),

child: Stack(

children: [

Positioned(

top: -20,

left: 15,

child: Image.asset(

"assets/$image.png",

width: 170,

),

),

Positioned(

top: 30,

right: 25,

child: Row(

crossAxisAlignment:
CrossAxisAlignment.start,

children: [

Text(

"$temp",

style: TextStyle(

fontSize: 78,

fontWeight: FontWeight.bold,

foreground:
Paint()..shader = linearGradient,

),

),

Text(

"°",

style: TextStyle(

fontSize: 38,

fontWeight: FontWeight.bold,

foreground:
Paint()..shader = linearGradient,

),

),

],

),

),

Positioned(

left: 25,

bottom: 95,

child: Text(

weather,

style: const TextStyle(

color: Colors.white,

fontSize: 26,

fontWeight: FontWeight.bold,

),

),

),

Positioned(

left: 25,

bottom: 70,

child: Text(

DateFormat("d MMMM, EEEE")
.format(date),

style: const TextStyle(

color: Colors.white70,

),

),

),

Positioned(

bottom: 18,

left: 10,

right: 10,

child: Row(

mainAxisAlignment:
MainAxisAlignment.spaceEvenly,

children: [

weatherItem(

text: "Wind",

value: wind,

unit: " km/h",

imageUrl:
"assets/windspeed.png",

),

weatherItem(

text: "Humidity",

value: humidity,

unit: "%",

imageUrl:
"assets/humidity.png",

),

weatherItem(

text: "Max",

value: maxTemp,

unit: "°C",

imageUrl:
"assets/max-temp.png",

),

],

),

),

],

),

),

const SizedBox(height: 30),
//==========================
// FORECAST SECTION
//==========================

Container(
width: double.infinity,
decoration: const BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.only(
topLeft: Radius.circular(35),
topRight: Radius.circular(35),
),
),
child: Column(
children: [

const SizedBox(height: 20),

const Text(
"5 Day Forecast",
style: TextStyle(
fontSize: 22,
fontWeight: FontWeight.bold,
),
),

const SizedBox(height: 15),

ListView.builder(
shrinkWrap: true,
physics: const NeverScrollableScrollPhysics(),
itemCount: widget.consolidateWeatherList.length,
itemBuilder: (context, index) {

var item = widget.consolidateWeatherList[index];

DateTime forecastDate =
DateTime.fromMillisecondsSinceEpoch(
item["dt"] * 1000);

String day =
DateFormat("EEEE").format(forecastDate);

String weather =
item["weather"][0]["main"];

String forecastImage =
getWeatherImage(weather);

int minTemp =
item["main"]["temp_min"].round();

int maxTemp =
item["main"]["temp_max"].round();

return Card(
margin: const EdgeInsets.symmetric(
horizontal: 18,
vertical: 8,
),
elevation: 4,
shadowColor: Colors.black12,
shape: RoundedRectangleBorder(
borderRadius:
BorderRadius.circular(18),
),
child: ListTile(

leading: Image.asset(
"assets/$forecastImage.png",
width: 45,
),

title: Text(
day,
style: const TextStyle(
fontWeight: FontWeight.bold,
fontSize: 17,
),
),

subtitle: Text(weather),

trailing: Text(
"$maxTemp° / $minTemp°",
style: const TextStyle(
fontWeight: FontWeight.bold,
fontSize: 18,
),
),

),
);
},
),

const SizedBox(height: 25),
],
),
),

const SizedBox(height: 20),
],
),
),
);
}
}

