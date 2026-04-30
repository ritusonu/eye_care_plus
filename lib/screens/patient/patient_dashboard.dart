import 'package:eye_care_plus/screens/patient/appointment_screen.dart';
import 'package:eye_care_plus/screens/patient/eye_scanning_screen.dart';
import 'package:eye_care_plus/screens/patient/report_list_screen.dart';

import 'package:flutter/material.dart';
import 'package:eye_care_plus/screens/patient/profile_screen.dart';
import '../../l10n/app_localizations.dart';

class PatientDashboard extends StatefulWidget {
  final String patientName;
  final String patientEmail;

  const PatientDashboard({
    super.key,
    required this.patientName,
    required this.patientEmail,
  });

  @override
  State<PatientDashboard> createState() => _PatientDashboardState();
}

class _PatientDashboardState extends State<PatientDashboard> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

      ),

        // DRAWER
        drawer: Drawer(
          child: Column(
            children: [

              // Drawer Header
              UserAccountsDrawerHeader(
                accountName: Text(widget.patientName),
                accountEmail:  Text(widget.patientEmail),
                currentAccountPicture: const CircleAvatar(
                  child: Icon(Icons.person, size: 40),
                ),
              ),

              // Drawer Items
              _drawerItem(
                icon: Icons.person,
                title: "My Profile",
                onTap: () {
                  Navigator.pop(context); // close drawer
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>ProfileScreen(name: widget.patientName,email:widget.patientEmail,),
                    ),
                  );
                },
              ),

              _drawerItem(
                icon: Icons.visibility,
                title: "Start Eye Screening",
                onTap: () {
                  Navigator.push(context,MaterialPageRoute(builder: (context)=>const EyeScanningScreen()),);
                  // Navigate to screening page
                },
              ),

              _drawerItem(
                icon: Icons.insert_drive_file,
                title: "View Reports",
                onTap: () {
                  Navigator.push(context,MaterialPageRoute(builder: (context)=>const ReportListScreen()),);
                  // Navigate to reports
                },
              ),

              _drawerItem(
                icon: Icons.calendar_today,
                title: "Book Appointment",
                onTap: () {
                  Navigator.push(context,MaterialPageRoute(builder:(context)=>AppointmentScreen()));
                  // Navigate to appointment screen
                },
              ),

              const Spacer(),

              const Divider(),

              _drawerItem(
                icon: Icons.logout,
                title: "Logout",
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pop(context); // go back to login
                },
              ),
            ],
          ),
        ),


              body: Container(
                width: double.infinity,
        height: double.infinity,
        color: Colors.teal,
        child:Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              "Welcome, ${widget.patientName} 👋",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

          ],
        ),
      ),
      ),
    );
  }
Widget _drawerItem({
    required IconData icon,
    required String title,
  required VoidCallback onTap,
}){
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: onTap,
    );
}
}
