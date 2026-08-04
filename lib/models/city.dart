class City{
  bool isSelected;
  final String city;
  final String country;
  final bool isDefault;

  City({required this.isSelected, required this.city, required this.country, required this.isDefault});

  //List of Cities data
  static List<City> citiesList = [

    City(
      isSelected: true,
      city: 'Pune',
      country: 'India',
      isDefault: true,
    ),

    City(
      isSelected: false,
      city: 'Delhi',
      country: 'India',
      isDefault: false,
    ),

    City(
      isSelected: false,
      city: 'Bengaluru',
      country: 'India',
      isDefault: false,
    ),

    City(
      isSelected: false,
      city: 'Hyderabad',
      country: 'India',
      isDefault: false,
    ),

    City(
      isSelected: false,
      city: 'Chennai',
      country: 'India',
      isDefault: false,
    ),

    City(
      isSelected: false,
      city: 'Kolkata',
      country: 'India',
      isDefault: false,
    ),

    City(
      isSelected: false,
      city: 'Mumbai',
      country: 'India',
      isDefault: false,
    ),

    City(
      isSelected: false,
      city: 'Ahmedabad',
      country: 'India',
      isDefault: false,
    ),

    City(
      isSelected: false,
      city: 'Jaipur',
      country: 'India',
      isDefault: false,
    ),

    City(
      isSelected: false,
      city: 'Lucknow',
      country: 'India',
      isDefault: false,
    ),

    City(
      isSelected: false,
      city: 'Surat',
      country: 'India',
      isDefault: false,
    ),

    City(
      isSelected: false,
      city: 'Nagpur',
      country: 'India',
      isDefault: false,
    ),

    City(
      isSelected: false,
      city: 'Indore',
      country: 'India',
      isDefault: false,
    ),

    City(
      isSelected: false,
      city: 'Bhopal',
      country: 'India',
      isDefault: false,
    ),

    City(
      isSelected: false,
      city: 'Visakhapatnam',
      country: 'India',
      isDefault: false,
    ),

    City(
      isSelected: false,
      city: 'Chandigarh',
      country: 'India',
      isDefault: false,
    ),

    City(
      isSelected: false,
      city: 'Kochi',
      country: 'India',
      isDefault: false,
    ),

    City(
      isSelected: false,
      city: 'Goa',
      country: 'India',
      isDefault: false,
    ),

    City(
      isSelected: false,
      city: 'Mysuru',
      country: 'India',
      isDefault: false,
    ),

    City(
      isSelected: false,
      city: 'Chhatrapati Sambhajinagar',
      country: 'India',
      isDefault: false,
    ),
  ];

  //Get the selected cities
  static List<City> getSelectedCities(){
    List<City> selectedCities = City.citiesList;
    return selectedCities
        .where((city) => city.isSelected == true)
        .toList();
  }
}






















