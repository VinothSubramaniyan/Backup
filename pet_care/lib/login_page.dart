import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:country_picker/country_picker.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String? verificationId="";
  final FirebaseAuth _auth = FirebaseAuth.instance;
  int timeLimit = 5;
  Timer? timer;
  bool enableOtpFields = false;
  bool resend = false;
  String ResendOption = "Resend OTP";
  bool isTimerRunning = false;
  Country? selectedCountry;


  final phoneController = TextEditingController();
  final otpControllers = List.generate(4, (index) => TextEditingController());
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    timer?.cancel();
    phoneController.dispose();
    otpControllers.forEach((controller) => controller.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(children: [
        Container(
          height: MediaQuery.sizeOf(context).height * 0.6,
          width: MediaQuery.sizeOf(context).width * 1,
          decoration: BoxDecoration(color: Color(0xFFF10069)),
          child: Align(
            alignment: Alignment.center,
            child: Container(
              width: MediaQuery.sizeOf(context).width * 0.5,
              height: MediaQuery.sizeOf(context).height * 0.2,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(50))),
              child: ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(50)),
                child: Image.asset(
                  'assets/PetCareLogo.jpg',
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            height: MediaQuery.sizeOf(context).height * 0.5,
            width: MediaQuery.sizeOf(context).width * 1,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40)),
                color: Colors.white),
            child: Form(
              key: _formKey,
              child: Column(children: [
                Padding(
                  padding: const EdgeInsets.only(right: 40, top: 20),
                  child: Text(
                    "Enter Your Mobile Number",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 140,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<Country>(
                              focusColor: Color(0xFFF10069),
                              isExpanded: true,
                              itemHeight: 48,
                              iconSize: 18,
                              style: TextStyle(fontSize: 14, color: Colors.black),
                              value: selectedCountry,
                              menuMaxHeight: 200,
                              onChanged: (Country? newCountry) {
                                setState(() {
                                  selectedCountry = newCountry;
                                  print('Selected: ${newCountry?.name} (+${newCountry?.phoneCode})');
                                });
                              },
                              items: () {
                                List<MapEntry<int, Country>> entries =
                                CountryService()
                                    .getAll()
                                    .toList()
                                    .asMap()
                                    .entries
                                    .toList();

                                entries.sort((a, b) => a.value.name
                                    .compareTo(b.value.name));

                                return entries
                                    .map((entry) => DropdownMenuItem<Country>(
                                  value: entry.value,
                                  child: Row(
                                    children: [
                                      Text(entry.value.flagEmoji,
                                          style:
                                          TextStyle(fontSize: 16)),
                                      SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          '${entry.value.name} (+${entry.value.phoneCode})',
                                          style:
                                          TextStyle(fontSize: 14),
                                          overflow:
                                          TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ))
                                    .toList();
                              }(),
                            ),
                          ),
                        ),
                      ),
                              SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          controller: phoneController,
                          keyboardType: TextInputType.phone,
                          validator: (value) {
                            if (value == null ||
                                value.isEmpty ) {
                              return "Enter 10-digit number";
                            }else if (!RegExp(r'^[0-9]{10}$').hasMatch(value)){
                              return "Enter a valid phone number";
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            labelText: 'Mobile Number',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: isTimerRunning
                      ? null
                      : () {
                    if (_formKey.currentState!.validate()) {
                      String phone = '+${selectedCountry?.phoneCode ?? '91'}${phoneController.text}';
                      _auth.verifyPhoneNumber(
                        phoneNumber: "+917305898582",
                        timeout: Duration(seconds: 60),
                        verificationCompleted: (PhoneAuthCredential credential) async {
                          await _auth.signInWithCredential(credential);
                          print("Auto-verification completed and user signed in");
                        },
                        verificationFailed: (FirebaseAuthException e) {
                          print("Verification failed: ${e.message}");
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Verification failed: ${e.message}")));
                        },
                        codeSent: (String verId, int? resendToken) {
                          setState(() {
                            verificationId = verId;
                            enableOtpFields = true;
                            StartTimer();
                          });
                        },
                        codeAutoRetrievalTimeout: (String verId) {
                          verificationId = verId;
                        },
                      );
                    }
                  },
                  child: Text(
                    "Send OTP",
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(Color(0xFFF10069)),
                    shape: MaterialStateProperty.all(RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20)))),
                  ),
                ),
                SizedBox(height: 20),
                if (enableOtpFields) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(4, (index) {
                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: 5),
                        width: 50,
                        child: TextFormField(
                          controller: otpControllers[index],
                          enabled: enableOtpFields,
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          maxLength: 1,
                          onChanged: (value) {
                            if (value.isNotEmpty && index < 3) {
                              FocusScope.of(context).nextFocus();
                            }
                            if (index == 3 && value.isNotEmpty) {
                              String otp = otpControllers
                                  .map((controller) => controller.text)
                                  .join();
                              if (otp.length == 4) {
                                // ✅ Call OTP verification here
                                print("OTP Entered: $otp");
                              }
                            }
                          },
                          decoration: InputDecoration(
                            counterText: "",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      );
                    }),
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.only(left: 80, right: 30),
                    child: Row(
                      children: [
                        Text('enter the otp within : ${timeLimit}s'),
                        SizedBox(width: 10),
                        if (resend)
                          InkWell(
                            onTap: StartTimer,
                            child: Text(ResendOption,
                                style:
                                TextStyle(color: Color(0xFFF10069))),
                          ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () async {
                      String otp = otpControllers.map((c) => c.text).join();
                      if (otp.length == 4 && verificationId != null) {
                        PhoneAuthCredential credential = PhoneAuthProvider.credential(
                          verificationId: verificationId!,
                          smsCode: otp,
                        );
                        try {
                          await _auth.signInWithCredential(credential);
                          print("User signed in successfully!");
                          // Navigate to home or next screen
                        } catch (e) {
                          print("Error signing in: $e");
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Invalid OTP")));
                        }
                      }

                    },
                    style: ButtonStyle(
                        backgroundColor:
                        MaterialStateProperty.all(Color(0xFFF10069)),
                        shape: MaterialStateProperty.all(
                            RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.all(Radius.circular(20))))),
                    child: Text("Confirm OTP",
                        style: TextStyle(color: Colors.white)),
                  )
                ]
              ]),
            ),
          ),
        )
      ]),
    );
  }

  void StartTimer() {
    timer?.cancel();
    setState(() {
      timeLimit = 5;
      enableOtpFields = true;
      resend = false;
      isTimerRunning = true;
      ResendOption = "Resend OTP";
      otpControllers.forEach((controller) => controller.clear());
    });

    timer = Timer.periodic(Duration(seconds: 1), (Timer t) {
      if (timeLimit > 0) {
        setState(() {
          timeLimit--;
        });
      } else {
        t.cancel();
        setState(() {
          resend = true;
          isTimerRunning = false;
        });
      }
    });
  }

}
