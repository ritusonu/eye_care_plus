import 'package:flutter/material.dart';

import '../auth/login_screen.dart';
import '../../l10n/app_localizations.dart';

import 'package:eye_care_plus/screens/doctor_screen/doctor_dashboard.dart';

class RegisterScreen extends StatefulWidget {
  final void Function(Locale) onLocaleChange;

  const RegisterScreen({super.key,
    required this.onLocaleChange,

  });

  @override
State<RegisterScreen> createState()=> _RegistrationScreenState();

}

class _RegistrationScreenState extends State<RegisterScreen> {


  //controllers

  final TextEditingController nameController= TextEditingController();
  final TextEditingController emailController= TextEditingController();
  final TextEditingController passwordController= TextEditingController();
  final TextEditingController confirmPasswordController= TextEditingController();

  //role selection
  String selectedRole='patient';
  final GlobalKey<FormState>_formkey= GlobalKey<FormState>();

  @override
  //dispose all
  void dispose()
  {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  
  //registration login
  void registerUser()
  {
    if(_formkey.currentState!.validate())
      {
        String name= nameController.text.trim();
        String email = emailController.text.trim();
        String password= passwordController.text.trim();

        print("Name:$name");
        print("Email:$email");
        print("Password:$password");
        print("Role:$selectedRole");


        //TODO : Send data to backend/firebase
        
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Registration Successful')),
        );


        //navigation to login with roll and email
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => LoginScreen(registeredName: name,

              registeredEmail: email,
              selectedRole: selectedRole!,
            ),
          ),
        );
      }
  }



  @override

  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title:Text(AppLocalizations.of(context).register),
        backgroundColor: Colors.blue,
        actions: [
          DropdownButton<Locale>(
            underline: const SizedBox(),
            icon: const Icon(Icons.language, color: Colors.white),
            onChanged: (locale) {
              widget.onLocaleChange(locale!);
            },
            items: const [
              DropdownMenuItem(
                value: Locale('en'),
                child: Text("English"),
              ),
              DropdownMenuItem(
                value: Locale('hi'),
                child: Text("हिंदी"),
              ),
            ],
          ),
        ],


      centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Form(key: _formkey,
          child:Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // App title
              Text(AppLocalizations.of(context).createAccount,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              // Name Field
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context).fullName,
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),

                validator: (value)
                {
                  if(value==null|| value.isEmpty)
                    {
                      return "Name can not be empty";
                    }
                  final nameRegex = RegExp(r'^[a-zA-Z ]+$');
                  if (!nameRegex.hasMatch(value)) {
                    return "Name should contain only letters";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Email Field
              TextFormField(

                controller: emailController,
                decoration: InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),

                validator: (value){
                  if(value==null||value.isEmpty)
                    {
                      return "Email is required";
                    }
                  final emailRegex = RegExp(
                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                  if (!emailRegex.hasMatch(value)) {
                    return "Enter a valid email address";
                  }

                  return null;
                }
              ),

              const SizedBox(height: 20),

              // Password Field
              TextFormField(
                controller: passwordController,
                obscureText: true,

                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),
                validator: (value){
                  if(value==null||value.length<8)
                    {
                      return "password must be at least 8n characters";
                    }
                  return null;
                }
              ),

              const SizedBox(height: 20),

              // Confirm Password Field
              TextFormField(
                controller: confirmPasswordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Confirm Password",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock_outline),
                ),
                validator: (value)
                  {
                    if(value!=passwordController.text)
                      {
                        return "Password does not match";
                      }
                    return null;
                  }
              ),

              const SizedBox(height: 20),

              // Role Selection (Patient / Doctor)
              DropdownButtonFormField<String>(

                decoration: const InputDecoration(
                  labelText: "Select Role",
                  border: OutlineInputBorder(),
                ),

                items: const [
                  DropdownMenuItem(
                    value: "patient",
                    child: Text("Patient"),
                  ),
                  DropdownMenuItem(
                    value: "doctor",
                    child: Text("Doctor"),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    selectedRole=value!;

                  });

                },
              ),

              const SizedBox(height: 30),

              // Register Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed:registerUser,
                  child: const Text(
                    "Register",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // Back to Login
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child:Text(AppLocalizations.of(context).alreadyHaveAccount,
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}
