import 'package:flutter/material.dart';

class PatientReportScreen extends StatelessWidget {

  final String patientName;
  final String reportDate;
  final String diagnosis;
  final String confidence;
  final String notes;

  const PatientReportScreen({
    super.key,
    required this.patientName,
    required this.reportDate,
    required this.diagnosis,
    required this.confidence,
    required this.notes,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // ---------- App Bar ----------
      appBar: AppBar(
        title: const Text("Patient Report"),
        centerTitle: true,
      ),

      // ---------- Body ----------
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ---------- Patient Name ----------
            Text(
              patientName,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              "Report Date: $reportDate",
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 25),

            // ---------- Diagnosis ----------
            _sectionTitle("AI Diagnosis"),

            _infoCard(
              icon: Icons.visibility,
              content: diagnosis,
            ),

            const SizedBox(height: 20),

            // ---------- Confidence ----------
            _sectionTitle("Confidence Level"),

            _infoCard(
              icon: Icons.bar_chart,
              content: confidence,
            ),

            const SizedBox(height: 20),

            // ---------- Doctor Notes ----------
            _sectionTitle("Doctor Notes"),

            _infoCard(
              icon: Icons.note,
              content: notes,
            ),

            const Spacer(),

            // ---------- Back Button ----------
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.arrow_back),
                label: const Text("Back"),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------- Section Title Widget ----------
  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // ---------- Info Card Widget ----------
  Widget _infoCard({required IconData icon, required String content}) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 28, color: Colors.blue),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                content,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
