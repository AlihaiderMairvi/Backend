import 'package:backendproject2/Models/user.dart';
import 'package:backendproject2/Services/auth.dart';
import 'package:backendproject2/Services/user.dart';
import 'package:backendproject2/Views/login.dart';
import 'package:flutter/material.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Register"),
        centerTitle: true,
        leading: Icon(Icons.arrow_back),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              //Foam
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  label: Text("Name"),
                ),
              ),
              TextField(
                controller: phoneController,
                decoration: InputDecoration(
                  label: Text("Phone"),
                ),
              ),
              TextField(
                controller: addressController,
                decoration: InputDecoration(
                  label: Text("Address"),
                ),
              ),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  label: Text("Email"),
                ),
              ),
              TextField(
                controller: passwordController,
                decoration: InputDecoration(
                  label: Text("Password"),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              //Loader
              isLoading
                  ? Center(
                      child: CircularProgressIndicator(),
                    )
                  :
                  //Register button
                  Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: ElevatedButton(
                          onPressed: () async {
                            if (emailController.text.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Email is empty')));
                              return;
                            }
                            if (passwordController.text.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Password is empty')));
                              return;
                            }
                            try {
                              isLoading = true;//when spinner is loading
                              setState(() {});
                              await AuthServices()//user signup
                                  .signupUser(
                                      email: emailController.text,
                                      password: passwordController.text)
                                  .then((val) async {
                                await UserServices()//data of user is save in db
                                    .createUser(UserModel(
                                  docId: val!.uid.toString(),
                                  name: nameController.text,
                                  email: emailController.text,
                                  phone: phoneController.text,
                                  address: addressController.text,
                                ))
                                    .then((val) {
                                  isLoading = false;//here spinner is fasle means it hides
                                  setState(() {});
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => LoginView()));
                                  showDialog(
                                      context: context,
                                      builder: (context) {
                                        return AlertDialog(
                                          title: Text("Message"),
                                          content: Text(
                                              "User registartion is successfully done"),
                                          actions: [
                                            TextButton(
                                                onPressed: () {
                                                  Navigator.pop(context);
                                                },
                                                child: Text("Okay"))
                                          ],
                                        );
                                      });
                                });
                              });
                            } catch (e) {
                              isLoading = false;
                              setState(() {});
                              ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(e.toString())));
                            }
                          },
                          child: Text("Register")),
                    )
            ],
          ),
        ),
      ),
    );
  }
}

//what actually done in this page:

//Shows loading spinner while registering.
//
// Validates email and password.
//
// Creates user using Firebase/AuthService.
//
// Saves user data.
//
// Shows success dialog or error message.