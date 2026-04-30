import 'package:flutter/material.dart';

class ReportDetailsScreen extends StatefulWidget {
  final String eye;
  final String date;
  final String result;

  const ReportDetailsScreen({
    super.key,
    required this.eye,
    required this.date,
    required this.result,
  });

  @override
  State<ReportDetailsScreen> createState() => _ReportDetailsScreenState();
}

class _ReportDetailsScreenState extends State<ReportDetailsScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Report Details"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Eye info
            Text(
              "Eye Scanned:",
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            Text(
              widget.eye,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            // Date info
            Text(
              "Scan Date:",
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            Text(
              widget.date,
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            // Result
            Text(
              "Result:",
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            Text(
              widget.result,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: widget.result == "Normal"
                    ? Colors.green
                    : Colors.red,
              ),
            ),

            const SizedBox(height: 40),

            // Placeholder image
            Center(
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.remove_red_eye,
                  size: 80,
                  color: Colors.black54,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
