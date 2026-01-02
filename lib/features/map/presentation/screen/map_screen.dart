import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:store_app_am/core/theme/colors.dart' show ColorsManager;
import 'package:store_app_am/core/util/cubit/home_cubit.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => MapScreenState();
}

class MapScreenState extends State<MapScreen> {
  Completer<GoogleMapController> controller1 = Completer<GoogleMapController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMap(
        mapType: MapType.normal,
                initialCameraPosition: CameraPosition(
                  target: LatLng(30.163656, 31.625738),
                  zoom: 18,
                ),
                markers: {
                  HomeCubit.get(context).marker,
                },
                onCameraMove: (CameraPosition position) {
                  HomeCubit.get(context).marker = Marker(
                    markerId: const MarkerId('current_location'),
                    position: position.target,
                    draggable: true,
                    infoWindow: InfoWindow(
                      title: 'Current Location',
                      snippet: 'Lat: ${position.target.latitude}, Lng: ${position.target.longitude}',
                    ),
                  );

                  // debugPrint('Camera moved to: ${position.target.latitude}, ${position.target.longitude}');
                },
                onCameraIdle: () {
                  // debugPrint('Camera movement stopped');
                },
                onCameraMoveStarted: () {
                  // debugPrint('Camera movement started');
                },
                onMapCreated: (GoogleMapController controller) {
                  HomeCubit.get(context).mapsController = controller;
                },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: ColorsManager.primaryColor,
        child: const Icon(
          Icons.location_on,
          color: ColorsManager.colorWhite,
        ),
        onPressed: () {
          moveToCairo();
        },
      ),
    );
  }

  Future<void> moveToCairo() async {
    GoogleMapController controller = await controller1.future;
    controller.animateCamera(
      CameraUpdate.newCameraPosition(CameraPosition(
          target: LatLng(30.19319986865707, 31.319071065165044), zoom: 16)),
    );
  }

  BitmapDescriptor icon() {
    return BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed);
  }
}
