// ignore_for_file: prefer_const_constructors, sized_box_for_whitespace, avoid_unnecessary_containers, unused_local_variable, non_constant_identifier_names, avoid_print

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/getuserslenght.dart';
import '../model/usermodel.dart';
import '../utils/app-constant.dart';
// import 'speceficcustomerorderscreen.dart';

class AllUserData extends StatefulWidget {
  const AllUserData({super.key});

  @override
  State<AllUserData> createState() => _AllUserDataState();
}

class _AllUserDataState extends State<AllUserData> {
  final GetUserLengthController _getUserLengthController =
      Get.put(GetUserLengthController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() {
          return Text(
              'Users (${_getUserLengthController.userCollectionLength.toString()})');
        }),
      ),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection('users')
            .orderBy("createdOn", descending: true)
            .snapshots(),
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.hasError) {
            return Container(
              child: Center(
                child: Text("Error Occured while fetching category!"),
              ),
            );
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Container(
              height: Get.height / 5,
              child: Center(
                child: CupertinoActivityIndicator(),
              ),
            );
          }

          if (snapshot.data!.docs.isEmpty) {
            return Center(
              child: Text("No users found!"),
            );
          }

          if (snapshot.data != null) {
            return ListView.builder(
              itemCount: snapshot.data!.docs.length,
              shrinkWrap: true,
              physics: BouncingScrollPhysics(),
              // gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              //   crossAxisCount: 2,
              //   mainAxisSpacing: 3,
              //   crossAxisSpacing: 3,
              //   childAspectRatio: 1.19,
              // ),
              itemBuilder: (context, index) {
                final Data = snapshot.data!.docs[index];
                UserModel userModel = UserModel(
                    uId: Data["uId"],
                    username: Data["username"],
                    email: Data["email"],
                    phone: Data["phone"],
                    userImg: Data["userImg"],
                    userDeviceToken: Data["userDeviceToken"],
                    country: Data["country"],
                    userAddress: Data["userAddress"],
                    street: Data["street"],
                    isAdmin: Data["isAdmin"],
                    isActive: Data["isActive"],
                    createdOn: Data["createdOn"]);
                return Card(
                  elevation: 5,
                  child: ListTile(
                    // onTap: () => Get.to(
                    //   () => SpecificCustomerOrderScreen(
                    //       docId: snapshot.data!.docs[index]['uId'],
                    //       customerName: snapshot.data!.docs[index]
                    //           ['customerName']),
                    // ),

                    leading: CircleAvatar(
                      backgroundColor: AppConstant.appSecondaryColor,
                      backgroundImage: CachedNetworkImageProvider(
                        userModel.userImg,
                        errorListener: (err) {
                          // Handle the error here
                          print('Error loading image');
                          Icon(Icons.error);
                        },
                      ),
                    ),
                    title: Text(userModel.username),
                    subtitle: Text(userModel.email),
                    trailing: Icon(Icons.edit),
                  ),
                );
              },
            );
          }

          return Container();
        },
      ),
    );
  }
}
