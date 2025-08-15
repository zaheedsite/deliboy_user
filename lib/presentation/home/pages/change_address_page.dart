import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:location/location.dart';

import '../../../core/core.dart';
import '../../../data/datasources/auth_local_datasource.dart';
import '../../../data/datasources/nominatim_service.dart';
import '../bloc/get_user/get_user_bloc.dart';
import '../widgets/map_picker_widget.dart';

class ChangeAddressPage extends StatefulWidget {
  const ChangeAddressPage({super.key});

  @override
  State<ChangeAddressPage> createState() => _ChangeAddressPageState();
}

class _ChangeAddressPageState extends State<ChangeAddressPage> {
  late final TextEditingController addressController;
  double? latitude;
  double? longitude;
  String? deliveryAddress;

  Future<void> getCurrentPosition() async {
    try {
      final location = Location();

      bool serviceEnabled = await location.serviceEnabled();
      if (!serviceEnabled) {
        serviceEnabled = await location.requestService();
        if (!serviceEnabled) return;
      }

      var permissionGranted = await location.hasPermission();
      if (permissionGranted == PermissionStatus.denied) {
        permissionGranted = await location.requestPermission();
        if (permissionGranted != PermissionStatus.granted) return;
      }

      final locationData = await location.getLocation();
      latitude = locationData.latitude;
      longitude = locationData.longitude;

      if (latitude != null && longitude != null) {
        await getAddressFromLatLng(latitude!, longitude!);
      }

      setState(() {});
    } on PlatformException catch (e) {
      debugPrint('Location error: ${e.message}');
    } catch (e) {
      debugPrint('Unknown error: $e');
    }
  }

  Future<void> getAddressFromLatLng(double lat, double lng) async {
    try {
      final address = await NominatimService.getAddressFromCoordinates(
        lat,
        lng,
      );
      if (address != null) {
        deliveryAddress = address;
        addressController.text = deliveryAddress!;
      }
    } catch (e) {
      debugPrint('Failed to get address: $e');
    }
  }

  @override
  void initState() {
    super.initState();
    addressController = TextEditingController();
    getCurrentPosition();
  }

  void _openMapPicker() async {
    final result = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder:
            (context) => MapPickerWidget(
              initialLatitude: latitude,
              initialLongitude: longitude,
              onLocationSelected: (lat, lng, address) {
                Navigator.pop(context, {
                  'latitude': lat,
                  'longitude': lng,
                  'address': address,
                });
              },
            ),
      ),
    );

    if (result != null) {
      setState(() {
        latitude = result['latitude'];
        longitude = result['longitude'];
        deliveryAddress = result['address'];
        addressController.text = deliveryAddress!;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Change Address'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.pop();
            context.read<GetUserBloc>().add(const GetUserEvent.getUser());
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child:
            latitude == null
                ? const Center(child: CircularProgressIndicator())
                : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Current Location Address:",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      deliveryAddress ?? '',
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 16),

                    // Map picker button
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: _openMapPicker,
                        icon: const Icon(Icons.map),
                        label: const Text('Pilih Lokasi di Peta'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    CustomTextField(
                      controller: addressController,
                      label: 'Enter address detail',
                      showLabel: false,
                    ),
                    const SizedBox(height: 24),
                    BlocConsumer<GetUserBloc, GetUserState>(
                      listener: (context, state) {
                        state.maybeWhen(
                          loaded: (data) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Address updated successfully'),
                                backgroundColor: AppColors.primary,
                              ),
                            );
                            AuthLocalDatasource().reSaveAuthData(data);
                            context.pop();
                          },
                          error: (msg) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(msg),
                                backgroundColor: Colors.red,
                              ),
                            );
                          },
                          orElse: () {},
                        );
                      },
                      builder: (context, state) {
                        return state.maybeWhen(
                          orElse:
                              () => Button.filled(
                                onPressed: () {
                                  context.read<GetUserBloc>().add(
                                    GetUserEvent.updateLatLong(
                                      latitude ?? 0.0,
                                      longitude ?? 0.0,
                                      addressController.text,
                                    ),
                                  );
                                },
                                label: "Change Address",
                              ),
                          loading:
                              () => const Center(
                                child: CircularProgressIndicator(),
                              ),
                        );
                      },
                    ),
                  ],
                ),
      ),
    );
  }
}
