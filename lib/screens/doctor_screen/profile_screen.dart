import 'package:flutter/material.dart';

class DoctorProfileScreen extends StatelessWidget {

  // These values come dynamically from login / registration
  final String doctorName;
  final String doctorEmail;

  const DoctorProfileScreen({
    super.key,
    required this.doctorName,
    required this.doctorEmail,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // ---------------- AppBar ----------------
      appBar: AppBar(
        title: const Text("Doctor Profile"),
        centerTitle: true,
      ),

      // ---------------- Body ----------------
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ---------------- Profile Header ----------------
            Center(
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 45,
                    child: Icon(Icons.person, size: 45),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    doctorName,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    doctorEmail,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // ---------------- Information Section ----------------
            const Text(
              "Professional Information",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            _infoTile(
              icon: Icons.medical_services,
              title: "Specialization",
              value: "Ophthalmologist",
            ),

            _infoTile(
              icon: Icons.work,
              title: "Experience",
              value: "8 Years",
            ),

            _infoTile(
              icon: Icons.local_hospital,
              title: "Hospital",
              value: "City Eye Care Center",
            ),

            const Spacer(),

            // ---------------- Logout Button ----------------
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.logout),
                label: const Text("Logout"),
                onPressed: () {
                  Navigator.pop(context); // back to dashboard
                  Navigator.pop(context); // back to login
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- Reusable Info Tile ----------------
  Widget _infoTile({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }
}
