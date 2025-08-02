class Geocoding {
  double lat, lon;
  String? name;

  Geocoding({required this.lat, required this.lon, this.name});

  factory Geocoding.fromJson(Map<String, dynamic> json) {
    return Geocoding(lat: json['lat'], lon: json['lon'], name: json['name']);
  }
}
