import 'package:flutter/material.dart';
import '../../widgets/form_field_card.dart';
import 'tenant_land_screen.dart';

class TenantPersonalScreen extends StatefulWidget {
  const TenantPersonalScreen({super.key});

  @override
  State<TenantPersonalScreen> createState() => _TenantPersonalScreenState();
}

class _TenantPersonalScreenState extends State<TenantPersonalScreen> {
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
      backgroundColor: const Color(0xFFF7F9F7),
      appBar: AppBar(
        title: const Text('Tenant Details'),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _sectionTitle('Personal Information'),

              FormFieldCard(controller: firstName, label: 'First Name'),
              FormFieldCard(controller: lastName, label: 'Last Name'),
              FormFieldCard(
                controller: phone,
                label: 'Phone Number',
                keyboard: TextInputType.phone,
              ),
              FormFieldCard(controller: village, label: 'Village'),
              FormFieldCard(controller: mandal, label: 'Mandal'),
              FormFieldCard(controller: district, label: 'District'),
              FormFieldCard(
                controller: pincode,
                label: 'Pincode',
                keyboard: TextInputType.number,
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                child: const Text('NEXT'),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TenantLandScreen(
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
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
