import 'package:flutter/material.dart';
import '../../services/auth_service.dart';
import '../user/home_screen.dart';
import 'signup_screen.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});


  @override
  State<LoginScreen> createState() => _LoginScreenState();

}



class _LoginScreenState extends State<LoginScreen> {


  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final AuthService auth = AuthService();



  void login() async {

    await auth.login(
      emailController.text,
      passwordController.text,
    );


    Navigator.pushReplacement(

      context,

      MaterialPageRoute(

        builder: (_) => UserHomeScreen(),

      ),

    );

  }



  @override
  Widget build(BuildContext context) {


    return Scaffold(


      appBar: AppBar(

        title: Text("Login"),

      ),



      body: Padding(


        padding: EdgeInsets.all(20),



        child: Column(


          children: [



            TextField(

              controller: emailController,

              decoration: InputDecoration(
                hintText: "Email",
              ),

            ),



            TextField(

              controller: passwordController,

              obscureText: true,

              decoration: InputDecoration(
                hintText: "Password",
              ),

            ),



            SizedBox(height:20),



            ElevatedButton(

              onPressed: login,

              child: Text("Login"),

            ),



            TextButton(


              onPressed: (){


                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder: (_) => SignupScreen(),

                  ),

                );


              },


              child: Text("Create New Account"),

            )



          ],

        ),

      ),


    );

  }

}