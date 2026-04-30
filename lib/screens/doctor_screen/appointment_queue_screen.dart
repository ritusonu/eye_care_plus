import 'package:flutter/material.dart';
import 'appointment_details_screen.dart';


class DoctorAppointmentsScreen extends StatefulWidget {
  const DoctorAppointmentsScreen({super.key});

  @override
  State<DoctorAppointmentsScreen> createState() =>
      _DoctorAppointmentsScreenState();
}

class _DoctorAppointmentsScreenState
    extends State<DoctorAppointmentsScreen> {

  // Temporary dummy appointment data (later comes from backend)
  final List<Map<String, String>> appointments = [
    {
      'patientName': 'Ravi Kumar',
      'date': '12 Sep 2026',
      'time': '10:30 AM',
      'status': 'Pending',
      'reportSummary':'early signs of cataract detected'
    },
    {
      'patientName': 'Anita Sharma',
      'date': '12 Sep 2026',
      'time': '11:15 AM',
      'status': 'Completed',
      'reportSummary':'normal vision,no reports found'
    },
    {
      'patientName': 'Suresh Patel',
      'date': '13 Sep 2026',
      'time': '09:00 AM',
      'status': 'Pending',
      'reportSummary':'early signs of cataract detected'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Appointments'),
        centerTitle: true,
      ),

      body: ListView.builder(
        itemCount: appointments.length,
        itemBuilder: (context, index) {
          final appointment = appointments[index];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            elevation: 3,
            child: ListTile(
              leading: const Icon(Icons.person, size: 35),
              title: Text(
                appointment['patientName']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Date: ${appointment['date']}"),
                  Text("Time: ${appointment['time']}"),
                ],
              ),
              trailing: Chip(
                label: Text(
                  appointment['status']!,
                  style: const TextStyle(color: Colors.white),
                ),
                backgroundColor:
                appointment['status'] == 'Completed'
                    ? Colors.green
                    : Colors.orange,
              ),
              onTap: () {
                 Navigator.push(
                     context,
                     MaterialPageRoute(
                       builder: (context) => AppointmentDetailScreen(
                        patientName: appointment['patientName']!,
                         date: appointment['date']!,
                     time: appointment['time']!,
                         status: appointment['status']!,
                         reportSummary: appointment['reportSummary']!,
                       ),
                    ),
                  );
              },
            ),
          );
        },
      ),
    );
  }
}
