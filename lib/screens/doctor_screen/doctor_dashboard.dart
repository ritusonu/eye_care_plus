import 'package:flutter/material.dart';
import 'package:eye_care_plus/screens/doctor_screen/appointment_queue_screen.dart';
import '../../l10n/app_localizations.dart';
import '../../screens/doctor_screen/profile_screen.dart';


class DoctorDashboard extends StatefulWidget
 {
    final String doctorName;
    final String doctorEmail;

    const DoctorDashboard(
      {super.key, required this.doctorName, required this.doctorEmail});


    @override
    State<DoctorDashboard> createState() => _DoctorDashboardState();
 }

class _DoctorDashboardState extends State<DoctorDashboard>
 {

   @override
   Widget build(BuildContext context)
     {

       return Scaffold
         (
            appBar: AppBar(title:Text(AppLocalizations.of(context).doctorDashboard,),),

       //drawer part

            drawer: Drawer
               (
                  child: Column
                    (
                      children: [
                        UserAccountsDrawerHeader(
                            accountName: Text(widget.doctorName),
                            accountEmail:Text(widget.doctorEmail),
                          currentAccountPicture: const CircleAvatar(
                            child: Icon(Icons.person,size: 40,),
                          ),
                        ),




                        ListTile(
                          leading: const Icon(Icons.calendar_today),
                          title:Text(AppLocalizations.of(context).viewAppointments),
                          onTap: (){

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const DoctorAppointmentsScreen(),
                                ),
                              );

                          },
                        ),


                        const Spacer(),
                        const Divider(),

                        ListTile(
                          leading: const Icon(Icons.logout),
                          title:Text(AppLocalizations.of(context).logout),
                          onTap: (){
                            Navigator.pop(context);//close drawer
                            Navigator.pop(context);//go back to Login
                          },
                        ),

                      ],
                    ),
               ),

         body: Padding(padding: const EdgeInsetsGeometry.all(20),
                       child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("${AppLocalizations.of(context).welcome} Dr. ${widget.doctorName} 👋",
                                style: const TextStyle(fontSize: 24,
                                fontWeight: FontWeight.bold),
                                ),
                                Text(
                                 widget.doctorEmail,
                                  style: const TextStyle(color: Colors.grey),
                                ),

                                const SizedBox(height: 30,),

                                Row(
                                  children: [
                                    _dashboardCard(
                                      icon:Icons.calendar_today,
                                      title: AppLocalizations.of(context).appointments,
                                      subtitle: AppLocalizations.of(context).viewPatientBookings,

                                    ),
                                    const SizedBox(width: 15,),
                                    _dashboardCard(
                                      icon:Icons.visibility,
                                      title: AppLocalizations.of(context).eyeReports,
                                      subtitle: AppLocalizations.of(context).reviewReports,

                                    )


                                  ],
                                )


                              ],
                       ),


             ),
         );
     }

     Widget _dashboardCard({required IconData icon,required String title, required String subtitle})
     {
       return Expanded(child:Card(
         elevation: 3,
         child:Padding(padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Icon(icon,size: 40,color: Colors.blue,),
                            const SizedBox(height: 10,),
                            Text(
                              title,
                              style: const TextStyle(fontSize:18,fontWeight: FontWeight.bold),
                            ),

                            const SizedBox(height: 6,),
                            Text(subtitle,
                                  textAlign: TextAlign.center,
                                  style:const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
       ),
       ),
       );
     }

 }