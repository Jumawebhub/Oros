import 'package:equatable/equatable.dart';

class LatLng extends Equatable {
  final double lat;
  final double lng;

  const LatLng({
    required this.lat,
    required this.lng,
  });

  factory LatLng.fromJson(Map<String, dynamic> json) {
    return LatLng(
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lat': lat,
      'lng': lng,
    };
  }

  LatLng copyWith({
    double? lat,
    double? lng,
  }) {
    return LatLng(
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
    );
  }

  @override
  List<Object?> get props => [lat, lng];

  @override
  String toString() => 'LatLng(lat: $lat, lng: $lng)';
}

