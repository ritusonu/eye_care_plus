import 'package:flutter/material.dart';

class EyeScanningScreen extends StatefulWidget{

  const EyeScanningScreen({super.key});

  @override
  State<EyeScanningScreen> createState()=> _EyeScanningScreenState();
}

class _EyeScanningScreenState extends State<EyeScanningScreen>
{
  bool isScanning = false;

  @override
    Widget build(BuildContext context){

      return Scaffold(
        appBar: AppBar(title:Text(" Eye Screening"),
        leading: IconButton(icon:const Icon(Icons.arrow_back),
          onPressed: (){
          Navigator.pop(context);
          },
        ),
        ),


        body:
          Padding(padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children:
              [
              Container
              (
                height: 250,
                width: double.infinity,
                decoration: BoxDecoration
                  (
                    color: Colors.lightBlue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center
                    (
                     child: Icon
                       (
                       Icons.camera_alt,
                        size: 80,
                         color: Colors.black,
                       ),
                    )
              ),
              const SizedBox(height: 30),

                Text(
                  isScanning? "Scanning under process" : "reddy to scan",
                  style: TextStyle(
                    color: Colors.white30,
                    fontWeight: FontWeight.w500,
                  ),
                ),

              const SizedBox(height: 30,),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon
                  (
                    icon:const Icon(Icons.camera),
                    label:Text(isScanning?"Scanning...":"Start eye scan"),
                    onPressed: ()
                    {
                      setState(() {
                        isScanning=true;
                      });

                      Future.delayed(const Duration(seconds:2),()
                      {
                        setState
                          (()
                        {
                          isScanning=false;
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Scan completed successfully!"),
                          ),
                        );
                      });

                      },
                ),
              )

            ],
          ),
          ),
    );


  }
}