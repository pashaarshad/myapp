import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class Alarm {
  final String id;
  final String name;
  final LatLng location;
  final double radius;
  final String sound;
  bool isActive;

  Alarm({
    required this.id,
    required this.name,
    required this.location,
    this.radius = 1.0,
    required this.sound,
    this.isActive = true,
  });
}
