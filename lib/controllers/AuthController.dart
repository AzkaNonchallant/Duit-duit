import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:manajemen_fe/constant/Constant.dart';
import 'package:manajemen_fe/views/HomePages.dart';

class Authcontroller extends GetxController {
  final isLoading = false.obs;
  final token = ''.obs;
  final userName = ''.obs;

  final box = GetStorage();

  Future register({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;

      var response = await http.post(
        Uri.parse('${url}auth/register'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'username': username,
          'email': email,
          'password': password,
        }),
      );

      if (response.statusCode == 201) {
        isLoading.value = false;
        final json = jsonDecode(response.body);
        token.value = json['token'];
        userName.value = json['user']['username'];
        box.write('token', token.value);
        box.write('userName', userName.value);
        Get.offAll(() => Homepages());
      } else {
        isLoading.value = false;
        Get.snackbar(
          'Error',
          response.body.toString(),
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        debugPrint(response.body);
      }
      ;
    } catch (e) {
      print(e.toString());
    }
  }

  Future login({required String email, required String password}) async {
    try {
      isLoading.value = true;

      var response = await http.post(
        Uri.parse('${url}auth/login'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({'email': email, 'password': password}),
      );
      print(response.statusCode);
      print(response.body);

      if (response.statusCode == 200) {
        isLoading.value = false;
        final json = jsonDecode(response.body);
        token.value = json['token'];
        Map<String, dynamic> decodedToken = JwtDecoder.decode(token.value);

        userName.value = decodedToken['name'];
        box.write('token', token.value);
        box.write('userName', userName.value);
        Get.offAll(() => Homepages());
      } else {
        isLoading.value = false;
        Get.snackbar(
          "Error",
          response.body.toString(),
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        debugPrint(response.body);
      }
    } catch (e) {
      print(e.toString());
    }
  }
}
