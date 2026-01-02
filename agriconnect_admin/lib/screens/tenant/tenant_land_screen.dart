import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../services/api_service.dart';
import '../maps/map_point_picker_screen.dart';

class TenantLandScreen extends StatefulWidget {
  final Map<String, dynamic> personalData;
  const TenantLandScreen({super.key, required this.personalData});

  @override
  State<TenantLandScreen> createState() => _TenantLandScreenState();
}

class _TenantLandScreenState extends State<TenantLandScreen> {
  final _formKey = GlobalKey<FormState>();

  final acresCtrl = TextEditingController();
  final cropsCtrl = TextEditingController();

  String? soilType;
  bool irrigationRequired = false;
  LatLng? location;
  bool loading = false;

  final List<String> soilTypes = [
    "Alluvial Soils",
    "Black Soils",
    "Red and Yellow Soils",
    "Laterite Soils",
    "Arid Soils",
    "Peaty and Marshy Soils",
    "Saline and Alkaline Soils",
    "Forest Soils (Mountain Soils)",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F6),
      appBar: AppBar(
        title: const Text("Land Requirement"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _title("Land Details"),
                    _input(acresCtrl, "Acres Required", TextInputType.number),
                    _dropdown(),
                    _input(cropsCtrl, "Preferred Crops", TextInputType.text),
                    SwitchListTile(
                      value: irrigationRequired,
                      onChanged: (v) => setState(() => irrigationRequired = v),
                      title: const Text("Irrigation Required"),
                      activeColor: const Color(0xFF4CAF50),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _locationButton(),
              const SizedBox(height: 24),
              loading
                  ? const Center(child: CircularProgressIndicator())
                  : _saveButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dropdown() {
    return DropdownButtonFormField<String>(
      value: soilType,
      decoration: _decoration("Soil Type"),
      items: soilTypes
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      onChanged: (v) => setState(() => soilType = v),
      validator: (v) => v == null ? "Select soil type" : null,
    );
  }

  Widget _locationButton() {
    return ElevatedButton.icon(
      style: _btnStyle(),
      icon: const Icon(Icons.location_on),
      label: Text(location == null ? "SELECT LOCATION" : "LOCATION SELECTED"),
      onPressed: () async {
        final res = await Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const MapPointPickerScreen()),
        );
        if (res != null) setState(() => location = res);
      },
    );
  }

  Widget _saveButton() {
    return ElevatedButton(
      style: _btnStyle(),
      child: const Text("SAVE TENANT"),
      onPressed: () async {
        if (!_formKey.currentState!.validate() || location == null) return;
        setState(() => loading = true);

        final data = {
          ...widget.personalData,
          "acres_required": double.parse(acresCtrl.text),
          "soil_type": soilType,
          "crops": cropsCtrl.text,
          "irrigation_required": irrigationRequired,
          "latitude": location!.latitude,
          "longitude": location!.longitude,
        };

        await ApiService.createTenant(data);
        setState(() => loading = false);
        Navigator.popUntil(context, (r) => r.isFirst);
      },
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4))
        ],
      ),
      child: child,
    );
  }

  Widget _input(TextEditingController c, String l, TextInputType t) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: c,
        keyboardType: t,
        decoration: _decoration(l),
        validator: (v) => v!.isEmpty ? "Required" : null,
      ),
    );
  }

  Widget _title(String t) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(t, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }

  InputDecoration _decoration(String l) {
    return InputDecoration(
      labelText: l,
      filled: true,
      fillColor: const Color(0xFFF9F9F9),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    );
  }

  ButtonStyle _btnStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF4CAF50),
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    );
  }
}

