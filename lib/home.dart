import 'dart:developer';
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';

import './user.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:scrren_cart/save.dart';
import 'package:firebase_storage/firebase_storage.dart';

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  TextEditingController firstnameController = TextEditingController();

  TextEditingController lastnameController = TextEditingController();
  TextEditingController dobController = TextEditingController();

  TextEditingController addressController = TextEditingController();
  TextEditingController mobController = TextEditingController();
  TextEditingController pinController = TextEditingController();
  List<user> usersList = [];

  ///INSTANCE FOR IMAGE PICKER
  final ImagePicker _imagePicker = ImagePicker();
  XFile? _selectedFile;
  Future<void> uploadImage({required String fileName}) async {
    log("ADD IMAGE TO FIREBASE");
    await FirebaseStorage.instance.ref().child(fileName).putFile(
          File(_selectedFile!.path),
        );
  }

  Future<String> downloadImageURL({required String fileName}) async {
    print("GET URL TO FIREBASE");
    String url =
        await FirebaseStorage.instance.ref().child(fileName).getDownloadURL();
    print("UPLOADED URL :$url");
    return url;
  }

  Future<void> addDataToFirebase({required String url}) async {
    print("UPLOAD DATA TO CLOUD");

    ///ADD LOGIC FIREBASE
    Map<String, dynamic> data = {
      'profilePic': url,
      'firstName': firstnameController.text.trim(),
      'lastName': lastnameController.text.trim(),
      'dob': dobController.text.trim(),
      'address': addressController.text.trim(),
      'mobile': mobController.text.trim(),
      'pin': pinController.text.trim(),
    };
    await FirebaseFirestore.instance
        .collection("usersInfo")
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .update(data);
    _selectedFile = null;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Data added"),
      ),
    );
  }

  Future<void> getDataFromFirebase() async {
    usersList.clear();
    QuerySnapshot response =
        await FirebaseFirestore.instance.collection("usersInfo").get();
    for (var value in response.docs) {
      print("Value:${value['firstName']}");

      usersList.add(user(
          profilePic: value['profilePic'],
          firstName: value['firstName'],
          lastName: value['lastName'],
          dob: value['dob'],
          address: value['address'],
          mobile: value['mobile'],
          pin: value['pin'],
          id: value.id));
    }
    print("LENGTH OF PLAYERS LIST:${usersList.length}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.arrow_back),
        actions: [const Icon(Icons.logout)],
      ),
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              (_selectedFile == null)
                  ? Image.asset("assets/prof.png")
                  : Image.file(
                      File(_selectedFile!.path),
                      fit: BoxFit.cover,
                    ),
              Padding(
                padding: const EdgeInsets.only(top: 20, left: 350),
                child: Container(
                    height: 34,
                    width: 80,
                    decoration: const BoxDecoration(
                        shape: BoxShape.circle, color: Colors.blue),
                    child: GestureDetector(
                        onTap: () async {
                          _selectedFile = await _imagePicker.pickImage(
                              source: ImageSource.gallery);
              
                          if (_selectedFile != null) {
                            print("File = ${_selectedFile!.path} ");
                            setState(() {});
                          }
                        },
                        child: const Icon(
                          Icons.camera_enhance_rounded,
                        ))),
              ),
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: TextField(
                  controller: firstnameController,
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: const BorderSide(
                        color: Colors.black,
                      ),
                    ),
                    hintText: "First",
                    hintStyle: GoogleFonts.quicksand(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: const Color.fromRGBO(0, 0, 0, 1),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: const BorderSide(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: TextField(
                  controller: lastnameController,
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: const BorderSide(
                        color: Colors.black,
                      ),
                    ),
                    hintText: "Last",
                    hintStyle: GoogleFonts.quicksand(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: const Color.fromRGBO(0, 0, 0, 1),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: const BorderSide(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: TextField(
                  controller: dobController,
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: const BorderSide(
                        color: Colors.black,
                      ),
                    ),
                    hintText: "DOB",
                    hintStyle: GoogleFonts.quicksand(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: const Color.fromRGBO(0, 0, 0, 1),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: const BorderSide(
                        color: Colors.white,
                      ),
                    ),
                    suffixIcon: GestureDetector(
                        onTap: () async {
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2025),
                          );
                          String formattedDate =
                              DateFormat.yMd().format(pickedDate!);
                          setState(() {
                            dobController.text = formattedDate;
                          });
                        },
                        child: const Icon(Icons.calendar_month)),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: TextField(
                  controller: mobController,
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: const BorderSide(
                        color: Colors.black,
                      ),
                    ),
                    hintText: "Mobile No.",
                    hintStyle: GoogleFonts.quicksand(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: const Color.fromRGBO(0, 0, 0, 1),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: const BorderSide(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: TextField(
                  controller: addressController,
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: const BorderSide(
                        color: Colors.black,
                      ),
                    ),
                    hintText: "Address",
                    hintStyle: GoogleFonts.quicksand(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: const Color.fromRGBO(0, 0, 0, 1),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: const BorderSide(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: TextField(
                  controller: pinController,
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: const BorderSide(
                        color: Colors.black,
                      ),
                    ),
                    hintText: "Pincode",
                    hintStyle: GoogleFonts.quicksand(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: const Color.fromRGBO(0, 0, 0, 1),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: const BorderSide(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.only(top: 3, left: 3),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                ),
                // border: Border.all(color: Colors.black)),
                child: MaterialButton(
                  minWidth: double.infinity,
                  height: 60,
                  onPressed: () async {
                    String fileName =
                        _selectedFile!.name + DateTime.now().toString();

                    /// ADD IMAGE TO FIREBASE
                    await uploadImage(fileName: fileName);

                    /// GET URL FROM FIREBASE
                    String url = await downloadImageURL(fileName: fileName);

                    /// UPLOAD INFO TO CLOUD DATABASE
                    addDataToFirebase(url: url);

                    ///GET
                    await getDataFromFirebase();

                    Navigator.of(context)
                        .push(MaterialPageRoute(builder: (context) {
                      return Save(
                        name: firstnameController.text +
                            " " +
                            lastnameController.text,
                        dob: dobController.text,
                        address: addressController.text,
                        pin: pinController.text,
                        mob: mobController.text,
                        profilepic: url,
                      );
                    }));
                    setState(() {});
                  },
                  color: const Color(0xff0095FF),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Text(
                    "SAVE",
                    style: GoogleFonts.quicksand(
                        fontSize: 22,
                        fontWeight: FontWeight.w300,
                        color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

@override
Widget build(BuildContext context) {
  // TODO: implement build
  throw UnimplementedError();
}
