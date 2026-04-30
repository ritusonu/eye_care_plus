import 'package:flutter/material.dart';
import '../auth/registration_screen.dart';
import '../patient/patient_dashboard.dart';
import 'package:eye_care_plus/screens/doctor_screen/doctor_dashboard.dart';

import '../../l10n/app_localizations.dart';

class LoginScreen extends StatefulWidget {
  final String registeredName;

  final String registeredEmail;
  final String selectedRole;


  const LoginScreen({
    super.key,
    required this.registeredName,

    required this.registeredEmail,
    required this.selectedRole,

  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();




}

class _LoginScreenState extends State<LoginScreen> {

  // Controllers to store input
  late TextEditingController emailController;
  final TextEditingController passwordController = TextEditingController();

  @override
  void initState(){
    super.initState();
    emailController= TextEditingController(text:widget.registeredEmail);
}

  @override
  void dispose() {
    // Always dispose controllers
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context).login),

        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child:Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              "EyeCare+",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            // Name Field


            // Email Fieldimport '../doctor/doctor_dashboard.dart';
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
            ),

            const SizedBox(height: 20),

            // Password Field
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock),
              ),
            ),

            const SizedBox(height: 30),

            // Login Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  String email = emailController.text.trim();
                  String password = passwordController.text.trim();
                  if(widget.selectedRole=='patient') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            PatientDashboard(patientName:widget.registeredName,
                                patientEmail: widget.registeredEmail),
                      ),
                    );
                  }
                  else{
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            DoctorDashboard(doctorName: widget.registeredName,
                                doctorEmail: widget.registeredEmail),
                      ),
                    );

                  }


                  print("Email: $email");
                  print("Password: $password");

                  // Later:
                  // validate inputs
                  // call API
                },
                child: const Text("Login", style: TextStyle(fontSize: 18)),
              ),
            ),

            const SizedBox(height: 15),

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child:Text(AppLocalizations.of(context).alreadyHaveAccount,
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}

