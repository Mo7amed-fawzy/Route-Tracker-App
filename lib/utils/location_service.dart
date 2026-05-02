import 'package:location/location.dart';

class LocationService {
  final Location location = Location();

  // ---------------------------
  // Internal helper (DRY)
  // ---------------------------
  Future<void> _ensureReady() async {
    await checkAndRequestLocationService();
    await checkAndRequestLocationPermission();
  }

  // ---------------------------
  // Service check
  // ---------------------------
  Future<void> checkAndRequestLocationService() async {
    var isServiceEnabled = await location.serviceEnabled();

    if (!isServiceEnabled) {
      isServiceEnabled = await location.requestService();

      if (!isServiceEnabled) {
        throw LocationServiceException();
      }
    }
  }

  // ---------------------------
  // Permission check
  // ---------------------------
  Future<void> checkAndRequestLocationPermission() async {
    var permissionStatus = await location.hasPermission();

    if (permissionStatus == PermissionStatus.deniedForever) {
      throw LocationPermissionDeniedForever();
    }

    if (permissionStatus == PermissionStatus.denied) {
      permissionStatus = await location.requestPermission();

      if (permissionStatus != PermissionStatus.granted) {
        throw LocationPermissionException();
      }
    }
  }

  // ---------------------------
  // Real-time location (Stream API)
  // ---------------------------
  Stream<LocationData> getRealTimeLocationData() async* {
    await _ensureReady();
    yield* location.onLocationChanged;
  }

  // ---------------------------
  // Single location fetch
  // ---------------------------
  Future<LocationData> getLocation() async {
    await _ensureReady();
    return await location.getLocation();
  }
}

// =======================================================
// Exceptions (Improved with messages)
// =======================================================

class LocationServiceException implements Exception {
  final String message;
  LocationServiceException([this.message = 'Location service is disabled']);

  @override
  String toString() => message;
}

class LocationPermissionException implements Exception {
  final String message;
  LocationPermissionException([this.message = 'Location permission denied']);

  @override
  String toString() => message;
}

class LocationPermissionDeniedForever implements Exception {
  final String message;
  LocationPermissionDeniedForever([
    this.message = 'Permission permanently denied. Enable it from settings.',
  ]);

  @override
  String toString() => message;
}
