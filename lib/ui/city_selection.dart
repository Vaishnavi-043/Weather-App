import 'package:flutter/material.dart';
import 'package:weather/models/city.dart';

class CitySelection extends StatefulWidget {
  const CitySelection({Key? key}) : super(key: key);

  @override
  State<CitySelection> createState() => _CitySelectionState();
}

class _CitySelectionState extends State<CitySelection> {
  List<City> cities = City.citiesList;
  List<City> filteredCities = [];

  @override
  void initState() {
    super.initState();
    filteredCities = cities;
  }

  void searchCity(String value) {
    setState(() {
      filteredCities = cities
          .where((city) =>
          city.city.toLowerCase().contains(value.toLowerCase()))
          .toList();
    });
  }

  int get totalSelected =>
      cities.where((city) => city.isSelected).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F8FF),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back,color: Colors.black),
          onPressed: (){
            Navigator.pop(context,true);
          },
        ),
        title: const Text(
          "Select Cities",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Column(
        children: [

          const SizedBox(height: 15),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              onChanged: searchCity,
              decoration: InputDecoration(
                hintText: "Search city...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                const EdgeInsets.symmetric(vertical: 15),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          const SizedBox(height: 15),

          Padding(
            padding:
            const EdgeInsets.symmetric(horizontal: 22),
            child: Row(
              children: [
                const Icon(Icons.location_city,
                    color: Colors.blue),
                const SizedBox(width: 8),
                Text(
                  "$totalSelected Cities Selected",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                )
              ],
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: ListView.builder(
              padding:
              const EdgeInsets.symmetric(horizontal: 15),
              itemCount: filteredCities.length,
              itemBuilder: (context, index) {
                City city = filteredCities[index];

                return AnimatedContainer(
                  duration:
                  const Duration(milliseconds: 250),
                  margin:
                  const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: city.isSelected
                        ? Colors.blue.shade50
                        : Colors.white,
                    borderRadius:
                    BorderRadius.circular(18),
                    border: Border.all(
                      color: city.isSelected
                          ? Colors.blue
                          : Colors.grey.shade200,
                      width: 1.2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(.15),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      )
                    ],
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      radius: 24,
                      backgroundColor:
                      Colors.blue.shade100,
                      child: const Icon(
                        Icons.location_city,
                        color: Colors.blue,
                      ),
                    ),

                    title: Text(
                      city.city,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),

                    subtitle: Text(city.country),

                    trailing: Checkbox(
                      activeColor: Colors.blue,
                      value: city.isSelected,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(5),
                      ),
                      onChanged: (value) {
                        setState(() {
                          city.isSelected = value!;
                        });
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton: SizedBox(
        width: 170,
        height: 55,
        child: FloatingActionButton.extended(
          backgroundColor: Colors.blue,
          onPressed: () {
            if (totalSelected == 0) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content:
                  Text("Please select at least one city"),
                ),
              );
              return;
            }

            Navigator.pop(context, true);
          },
          icon: const Icon(Icons.check),
          label: const Text(
            "Save Cities",
            style: TextStyle(fontSize: 17),
          ),
        ),
      ),
    );
  }
}