import 'package:eye_care_plus/screens/patient/report_details_screen.dart';
import 'package:flutter/material.dart';

class ReportListScreen extends StatefulWidget {
  const ReportListScreen({super.key});

  @override
  State<ReportListScreen> createState() => _ReportListScreenState();
}

class _ReportListScreenState extends State<ReportListScreen> {

  List<Map<String, String>> reports = [];

  @override
  void initState() {
    super.initState();
    loadReports();
  }

  void loadReports() {
    reports = [
      {
        "date": "10 Aug 2025",
        "eye": "Left Eye",
        "result": "Normal",
      },
      {
        "date": "05 Aug 2025",
        "eye": "Right Eye",
        "result": "Mild Issue",
      },
      {
        "date": "28 Jul 2025",
        "eye": "Both Eyes",
        "result": "Normal",
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Reports"),
      ),
      body: reports.isEmpty
          ? const Center(child: Text("No reports found"))
          : ListView.builder(
        itemCount: reports.length,
        itemBuilder: (context, index) {
          final report = reports[index];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.remove_red_eye),
              title: Text(report["eye"]!),
              subtitle: Text(
                "Date: ${report["date"]}\nResult: ${report["result"]}",
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(context,MaterialPageRoute(builder: (context)=> ReportDetailsScreen(eye: report["eye"]!, date:report["date"]!, result:report["result"]!,),));
              },
            ),
          );
        },
      ),
    );
  }
}
