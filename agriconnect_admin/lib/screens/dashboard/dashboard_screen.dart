import 'package:flutter/material.dart';
import '../tenant/tenant_personal_screen.dart';
import '../land_owner/owner_personal_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F6),
      appBar: AppBar(
        title: const Text("Admin Dashboard"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _card(
              context,
              "Add Tenant / Farmer",
              Icons.person_add,
              const TenantPersonalScreen(),
            ),
            _card(
              context,
              "Add Land Owner",
              Icons.agriculture,
              const OwnerPersonalScreen(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _card(BuildContext c, String t, IconData i, Widget page) {
    return GestureDetector(
      onTap: () => Navigator.push(c, MaterialPageRoute(builder: (_) => page)),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4))
          ],
        ),
        child: Row(
          children: [
            Icon(i, size: 40, color: const Color(0xFF4CAF50)),
            const SizedBox(width: 20),
            Text(t, style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}

