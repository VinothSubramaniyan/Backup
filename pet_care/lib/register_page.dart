import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pet_care/Entity/user_entity.dart';

import 'Controller/user_controller.dart';


class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  String? selectedGender;
  final UserController userController = Get.put(UserController());
  TextEditingController _nameController= TextEditingController();
  TextEditingController _ageController= TextEditingController();
  TextEditingController _emailController= TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(width:double.infinity,
          height: MediaQuery.sizeOf(context).height*.15,color: Color(0xFFF10069),),
          Align(alignment: Alignment.bottomCenter,
                      child: Container(height: MediaQuery.sizeOf(context).height*0.9,
                      decoration: BoxDecoration(color:Colors.white, borderRadius: BorderRadius.only(topRight: Radius.circular(40),topLeft: Radius.circular(40))),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [Container(width:MediaQuery.sizeOf(context).width*1,
                              height:MediaQuery.sizeOf(context).height*0.5,
                              child: ClipRRect(child: Image.asset("assets/petcare-register.png",
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                              ))),
                              SizedBox(height: 10,),
                            Row(
                              children: [SizedBox(width: 10,),
                                Text("Register Here",style: GoogleFonts.josefinSans(textStyle: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Color(0xFFF10069)),),)
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: TextFormField(controller: _nameController,
                                decoration: InputDecoration(
                                    labelText: "Name",hintText: "Enter Your Name",
                                    border: OutlineInputBorder(borderRadius:BorderRadius.all(Radius.circular(10)),
                                      borderSide: BorderSide(color: Color(0xFFF10069),width: 2))),),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: TextFormField(
                                controller: _ageController,
                                decoration: InputDecoration(
                                  labelText: "Age",hintText: "Enter Your Age ",
                                border: OutlineInputBorder(borderRadius:BorderRadius.all(Radius.circular(10)),
                                    borderSide: BorderSide(width: 2,color: Color(0xFFF10069),)),),keyboardType:TextInputType.number),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: TextFormField(
                                controller: _emailController,
                                decoration: InputDecoration(
                                  labelText: "Email",hintText: "Enter Your Email Id",
                                  border: OutlineInputBorder(borderRadius:BorderRadius.all(Radius.circular(10))
                                  ,borderSide: BorderSide(width: 2,color: Color(0xFFF10069))),
                              ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Gender", style: TextStyle(fontSize: 16)),
                                  RadioListTile<String>(
                                    title: Text("Male"),
                                    value: "Male",
                                    groupValue: selectedGender,
                                    activeColor: Color(0xFFF10069),
                                    onChanged: (value) {
                                      setState(() {
                                        selectedGender = value;
                                      });
                                    },
                                  ),
                                  RadioListTile<String>(
                                    title: Text("Female"),
                                    value: "Female",
                                    groupValue: selectedGender,
                                    activeColor: Color(0xFFF10069),
                                    onChanged: (value) {
                                      setState(() {
                                        selectedGender = value;
                                      });
                                    },
                                  ),
                                  RadioListTile<String>(
                                    title: Text("Other"),
                                    value: "Other",
                                    groupValue: selectedGender,
                                    activeColor: Color(0xFFF10069),
                                    onChanged: (value) {
                                      setState(() {
                                        selectedGender = value;
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ),

                            // Row(children: [CheckboxListTile(value: "Male", onChanged: _ageController)],),
                            // Padding(
                            //   padding: const EdgeInsets.all(12.0),
                            //   child: TextFormField(decoration: InputDecoration(labelText: "Name",hintText: "Name",
                            //       border: OutlineInputBorder(borderSide: BorderSide(width: 2,color: Color(0xFFF10069)))),),
                            // ),
                            SizedBox(height: 60,)
                          ],
                        ),
                      ),),),
          Align(
              alignment:Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: ElevatedButton(
                    style: ButtonStyle(
                        shadowColor: MaterialStateProperty.all(Color(0xFFF10069)),
                      backgroundColor: MaterialStateProperty.all(Color(0xFFF10069)),
                      minimumSize: MaterialStateProperty.all(Size(450,50))
                    ),
                    onPressed:(){
                    final User = userEntity(
                  userName: _nameController.text,
                  age: _ageController.text,
                  email: _emailController.text,
                  gender: selectedGender ?? '',
                );
                  userController.RegisterUser(User);},
                    child: Text("REGISTER",style: TextStyle(color: Colors.white,fontSize: 18,),)),
              )),]
      )
    );
  }
  void dispose(){
  }
}
