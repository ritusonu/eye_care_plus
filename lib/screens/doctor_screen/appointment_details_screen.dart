import 'package:flutter/material.dart';
import '../../screens/doctor_screen/patient_report_screen.dart';
class AppointmentDetailScreen extends StatefulWidget {
  final String patientName;
  final String date;
  final String time;
  final String status;
  final String reportSummary;

  const AppointmentDetailScreen({
    super.key,
    required this.patientName,
    required this.date,
    required this.time,
    required this.status,
    required this.reportSummary,
  });

  @override
  State<AppointmentDetailScreen> createState() =>
      _AppointmentDetailScreenState();
}

class _AppointmentDetailScreenState extends State<AppointmentDetailScreen> {
  late String appointmentStatus;

  @override
  void initState() {
    super.initState();
    appointmentStatus = widget.status;
  }

  void markAsCompleted() {
    setState(() {
      appointmentStatus = "Completed";
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Appointment marked as completed"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Appointment Details"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ---------------- Patient Name ----------------
            Text(
              "Patient Name",
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
              ),
            ),
            Text(
              widget.patientName,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            // ---------------- Date ----------------
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 20),
                const SizedBox(width: 10),
                Text("Date: ${widget.date}"),
              ],
            ),

            const SizedBox(height: 10),

            // ---------------- Time ----------------
            Row(
              children: [
                const Icon(Icons.access_time, size: 20),
                const SizedBox(width: 10),
                Text("Time: ${widget.time}"),
              ],
            ),

            const SizedBox(height: 20),

            // ---------------- Status ----------------
            Row(
              children: [
                const Icon(Icons.info_outline),
                const SizedBox(width: 10),
                Text(
                  "Status: $appointmentStatus",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: appointmentStatus == "Completed"
                        ? Colors.green
                        : Colors.orange,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // ---------------- Report Section ----------------
            const Text(
              "Eye Screening Report",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Text(
                  widget.reportSummary,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),

            const Spacer(),

            // ---------------- Action Buttons ----------------
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.visibility),
                    label: const Text("View Full Report"),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                           builder: (context) => PatientReportScreen(
                             patientName: widget.patientName,
                             reportDate: "12 Sep 2026",
                             diagnosis: "Early signs of cataract detected",
                             confidence: "87%",
                             notes: "Recommend further tests and regular monitoring",
                           ),
                         ),
                       );
                    },
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.check_circle),
                    label: const Text("Mark Completed"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    onPressed: appointmentStatus == "Completed"
                        ? null
                        : markAsCompleted,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
