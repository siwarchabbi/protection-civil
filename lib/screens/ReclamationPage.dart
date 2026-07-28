import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

class ReclamationPage extends StatefulWidget {
  const ReclamationPage({super.key});

  @override
  State<ReclamationPage> createState() => _ReclamationPageState();
}

class _ReclamationPageState extends State<ReclamationPage> {
  final TextEditingController descriptionController = TextEditingController();
  GoogleMapController? mapController;

  // Default location (Tunisia)
  LatLng selectedLocation = const LatLng(36.8065, 10.1815);

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  void _onTapLocation(LatLng location) {
    setState(() {
      selectedLocation = location;
    });
  }

  /// Go to current location
  Future<void> _goToMyLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _showMessage("خدمة تحديد الموقع غير مفعّلة");
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _showMessage("تم رفض إذن الموقع");
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _showMessage("تم رفض إذن الموقع نهائياً");
      return;
    }

    Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    LatLng myLocation = LatLng(position.latitude, position.longitude);

    setState(() {
      selectedLocation = myLocation;
    });

    mapController?.animateCamera(CameraUpdate.newCameraPosition(
      CameraPosition(target: myLocation, zoom: 15),
    ));
  }

  /// Send Reclamation
  void _sendReclamation() {
    if (descriptionController.text.trim().isEmpty) {
      _showMessage("يرجى وصف الحادث");
      return;
    }
    _showMessage("تم إرسال التبليغ بنجاح ✅");
    descriptionController.clear();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  void dispose() {
    descriptionController.dispose();
    mapController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.grey.shade100,
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  16,
                  16,
                  16,
                  16 + MediaQuery.of(context).padding.bottom,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      /// 🗺️ Map Card
                      Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: SizedBox(
                          height: 350,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Stack(
                              children: [
                                GoogleMap(
                                  onMapCreated: _onMapCreated,
                                  initialCameraPosition: CameraPosition(target: selectedLocation, zoom: 12),
                                  onTap: _onTapLocation,
                                  markers: {
                                    Marker(markerId: const MarkerId("selectedLocation"), position: selectedLocation),
                                  },
                                  myLocationEnabled: true,
                                  myLocationButtonEnabled: false,
                                ),
                                /// 📍 My location button
                                Positioned(
                                  bottom: 16,
                                  left: 16,
                                  child: FloatingActionButton(
                                    backgroundColor: Colors.red,
                                    onPressed: _goToMyLocation,
                                    child: const Icon(Icons.my_location, color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      /// 📝 Description Card
                      Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "وصف الحادث",
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red),
                              ),
                              const SizedBox(height: 12),
                              TextField(
                                controller: descriptionController,
                                maxLines: 5,
                                decoration: InputDecoration(
                                  hintText: "اكتب تفاصيل الحادث هنا...",
                                  filled: true,
                                  fillColor: Colors.grey.shade100,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      /// 🚨 Send Button
                      ElevatedButton.icon(
                        icon: const Icon(Icons.send, color: Colors.white),
                        label: const Text("إرسال البلاغ", style: TextStyle(color: Colors.white)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        onPressed: _sendReclamation,
                      ),

                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
