import 'package:flutter/material.dart';
import 'dart:math';
import 'package:sensors_plus/sensors_plus.dart';
import '../services/location_service.dart';
import '../widgets/simple_nav.dart';
import '../extensions/localization_extension.dart';

class KiblatPage extends StatefulWidget {
  const KiblatPage({super.key});

  @override
  State<KiblatPage> createState() => _KiblatPageState();
}

class _KiblatPageState extends State<KiblatPage> {
  double deviceHeading = 0;
  String location = 'Loading...';
  double? latitude;
  double? longitude;
  double kiblatDirection = 0;
  bool isLoadingLocation = true;
  bool _initStateCompleted = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initStateCompleted) {
      setState(() {}); // Force rebuild when locale changes
    }
  }

  @override
  void initState() {
    _initStateCompleted = true; // Set FIRST
    super.initState();
    _initializeLocation();
    _initializeCompass();
  }

  void _initializeCompass() {
    try {
      magnetometerEvents.listen((MagnetometerEvent event) {
        setState(() {
          // Calculate device heading from magnetometer
          deviceHeading = atan2(event.y, event.x) * 180 / pi;
          if (deviceHeading < 0) {
            deviceHeading += 360;
          }
        });
      });
    } catch (e) {
      print('Error initializing compass: $e');
    }
  }

  void _initializeLocation() async {
    try {
      // Get precise location using GPS (Google Location)
      final locationData = await LocationService.getPreciseLocation();
      if (locationData != null) {
        setState(() {
          latitude = locationData.latitude;
          longitude = locationData.longitude;
          location = locationData.locationName;
          isLoadingLocation = false;
        });
        _calculateKiblatDirection();
      } else {
        // Fallback to IP location if GPS is not available
        try {
          final ipLocationData = await LocationService.getLocationFromIP();
          setState(() {
            latitude = ipLocationData.latitude;
            longitude = ipLocationData.longitude;
            location = ipLocationData.locationName;
            isLoadingLocation = false;
          });
          _calculateKiblatDirection();
        } catch (e) {
          setState(() {
            location = 'Error: Unable to get location';
            isLoadingLocation = false;
          });
          print('IP Location error: $e');
        }
      }
    } catch (e) {
      print('GPS Location error: $e');
      // Fallback to IP location
      try {
        final ipLocationData = await LocationService.getLocationFromIP();
        setState(() {
          latitude = ipLocationData.latitude;
          longitude = ipLocationData.longitude;
          location = ipLocationData.locationName;
          isLoadingLocation = false;
        });
        _calculateKiblatDirection();
      } catch (e2) {
        setState(() {
          location = 'Error: Unable to get location';
          isLoadingLocation = false;
        });
        print('Fallback IP Location error: $e2');
      }
    }
  }

  void _calculateKiblatDirection() {
    // Only calculate if location data is available
    if (latitude == null || longitude == null) {
      return;
    }

    // Kaaba coordinates
    const double kaabaLat = 21.4225;
    const double kaabaLng = 39.8262;

    double lat1 = latitude! * pi / 180;
    double lat2 = kaabaLat * pi / 180;
    double dLng = (kaabaLng - longitude!) * pi / 180;

    double y = sin(dLng) * cos(lat2);
    double x = cos(lat1) * sin(lat2) - sin(lat1) * cos(lat2) * cos(dLng);
    double bearing = atan2(y, x) * 180 / pi;
    bearing = (bearing + 360) % 360;

    setState(() {
      kiblatDirection = bearing;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        elevation: 0,
        title: const Text(
          'Arah Kiblat',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: () {
              setState(() {
                isLoadingLocation = true;
              });
              _initializeLocation();
            },
            tooltip: 'Perbarui Lokasi',
          ),
        ],
      ),
      bottomNavigationBar: const SimpleNav(),
      body: isLoadingLocation
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(color: Colors.deepPurple),
                  const SizedBox(height: 16),
                  Text(context.l10n.loadingLocation),
                ],
              ),
            )
          : SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Location Info
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.deepPurple, width: 2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.location_on, color: Colors.deepPurple),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Lokasi Anda Saat Ini',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              location,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Lokasi Otomatis dari Google Location (GPS)',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.green,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Compass/Kiblat Direction
            Center(
              child: Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.deepPurple.shade50,
                  border: Border.all(color: Colors.deepPurple, width: 3),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepPurple.withOpacity(0.2),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Compass directions - rotates with device heading
                    Transform.rotate(
                      angle: -deviceHeading * pi / 180,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Positioned(
                            top: 16,
                            child: const Text(
                              'U',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 16,
                            child: const Text(
                              'S',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                          Positioned(
                            left: 16,
                            child: const Text(
                              'B',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                          Positioned(
                            right: 16,
                            child: const Text(
                              'T',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Kiblat Direction Indicator - rotates based on relative angle
                    Transform.rotate(
                      angle: (kiblatDirection - deviceHeading) * pi / 180,
                      child: Container(
                        width: 60,
                        height: 140,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.amber.shade400,
                              Colors.amber.shade600,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),

                    // Center circle
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.deepPurple,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.deepPurple.withOpacity(0.4),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.mosque,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Direction Info
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.amber.shade100,
                    Colors.orange.shade100,
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.amber, width: 2),
              ),
              child: Column(
                children: [
                  const Text(
                    'Arah Kiblat',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${kiblatDirection.toStringAsFixed(1)}°',
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _getDirectionName(kiblatDirection),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  String _getDirectionName(double bearing) {
    if (bearing < 22.5 || bearing >= 337.5) return 'Utara (U)';
    if (bearing < 67.5) return 'Timur Laut (TL)';
    if (bearing < 112.5) return 'Timur (T)';
    if (bearing < 157.5) return 'Tenggara (TG)';
    if (bearing < 202.5) return 'Selatan (S)';
    if (bearing < 247.5) return 'Barat Daya (BD)';
    if (bearing < 292.5) return 'Barat (B)';
    return 'Barat Laut (BL)';
  }
}
