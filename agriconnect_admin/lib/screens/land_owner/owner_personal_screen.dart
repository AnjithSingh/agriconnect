import 'package:flutter/material.dart';
import 'owner_land_screen.dart';

class OwnerPersonalScreen extends StatefulWidget {
  const OwnerPersonalScreen({super.key});

  @override
  State<OwnerPersonalScreen> createState() => _OwnerPersonalScreenState();
}

class _OwnerPersonalScreenState extends State<OwnerPersonalScreen> {
  final _formKey = GlobalKey<FormState>();

  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final phone = TextEditingController();
  final village = TextEditingController();
  final mandal = TextEditingController();
  final district = TextEditingController();
  final pincode = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Land Owner Details")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _field(firstName, "First Name"),
              _field(lastName, "Last Name"),
              _field(phone, "Phone", TextInputType.phone),
              _field(village, "Village"),
              _field(mandal, "Mandal"),
              _field(district, "District"),
              _field(pincode, "Pincode", TextInputType.number),

              const SizedBox(height: 20),

              ElevatedButton(
                child: const Text("NEXT"),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => OwnerLandScreen(
                          personalData: {
                            "first_name": firstName.text,
                            "last_name": lastName.text,
                            "phone": phone.text,
                            "village": village.text,
                            "mandal": mandal.text,
                            "district": district.text,
                            "pincode": pincode.text,
                          },
                        ),
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(TextEditingController c, String label,
      [TextInputType type = TextInputType.text]) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: c,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        validator: (v) => v!.isEmpty ? "Required" : null,
      ),
    );
  }
}
