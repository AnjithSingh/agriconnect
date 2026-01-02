import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../services/api_service.dart';
import '../maps/map_point_picker_screen.dart';

class OwnerLandScreen extends StatefulWidget {
  final Map<String, dynamic> personalData;
  const OwnerLandScreen({super.key, required this.personalData});

  @override
  State<OwnerLandScreen> createState() => _OwnerLandScreenState();
}

class _OwnerLandScreenState extends State<OwnerLandScreen> {
  final _formKey = GlobalKey<FormState>();

  final acresCtrl = TextEditingController();
  final cropsCtrl = TextEditingController();

  String? soilType;
  bool irrigation = false;
  LatLng? location;

  File? landImage;
  File? surveyDoc;

  final picker = ImagePicker();

  final soilTypes = [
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
        title: const Text("Land Profile"),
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
                    _input(acresCtrl, "Total Acres", TextInputType.number),
                    _dropdown(),
                    _input(cropsCtrl, "Crops Grown", TextInputType.text),
                    SwitchListTile(
                      value: irrigation,
                      onChanged: (v) => setState(() => irrigation = v),
                      title: const Text("Irrigation Available"),
                      activeColor: const Color(0xFF4CAF50),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _uploadTile("Upload Land Image", landImage, (f) => landImage = f),
              _uploadTile("Upload Survey Document", surveyDoc, (f) => surveyDoc = f),
              const SizedBox(height: 16),
              _locationButton(),
              const SizedBox(height: 24),
              _saveButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _uploadTile(String title, File? file, Function(File) onPick) {
    return _card(
      child: Row(
        children: [
          file == null
              ? const Icon(Icons.image, size: 40, color: Colors.grey)
              : Image.file(file, width: 50, height: 50, fit: BoxFit.cover),
          const SizedBox(width: 16),
          Expanded(child: Text(title)),
          IconButton(
            icon: const Icon(Icons.add_a_photo),
            onPressed: () => _pickImage(onPick),
          )
        ],
      ),
    );
  }

  Future<void> _pickImage(Function(File) onPick) async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.camera_alt),
            title: const Text("Camera"),
            onTap: () => Navigator.pop(context, ImageSource.camera),
          ),
          ListTile(
            leading: const Icon(Icons.photo),
            title: const Text("Gallery"),
            onTap: () => Navigator.pop(context, ImageSource.gallery),
          ),
        ],
      ),
    );

    if (source != null) {
      final img = await picker.pickImage(source: source);
      if (img != null) setState(() => onPick(File(img.path)));
    }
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
      child: const Text("SAVE LAND OWNER"),
      onPressed: () async {
        if (!_formKey.currentState!.validate() || location == null) return;

        final data = {
          ...widget.personalData,
          "acres": double.parse(acresCtrl.text),
          "soil_type": soilType,
          "crops": cropsCtrl.text,
          "irrigation": irrigation,
          "latitude": location!.latitude,
          "longitude": location!.longitude,
        };

        await ApiService.createLandOwner(data, landImage, surveyDoc);
        Navigator.popUntil(context, (r) => r.isFirst);
      },
    );
  }

  Widget _dropdown() {
    return DropdownButtonFormField<String>(
      value: soilType,
      decoration: _decoration("Soil Type"),
      items: soilTypes.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
      onChanged: (v) => setState(() => soilType = v),
      validator: (v) => v == null ? "Required" : null,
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

  Widget _card({required Widget child}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
