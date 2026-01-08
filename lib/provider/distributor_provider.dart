import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import '../model/distributor_login_model.dart';
import '../model/recharge_model.dart';

class DistributorVendorProvider with ChangeNotifier {
  List<LoginModel> getLoginModelData = List.empty(growable: true);
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  Future<Map<String, dynamic>> login(String username, String password) async {
    try {
      // Encode the username and password to Base64
      String encodedUsername = base64Encode(utf8.encode(username));
      String encodedPassword = base64Encode(utf8.encode(password));
      print("Username:$encodedUsername");
      print("Password:$encodedPassword");

      // Set query parameters
      Map<String, String> queryParams = {
        'ReqType': 'Login',
        'uid': encodedUsername,
        'pwd': encodedPassword,
      };

      // Call the API
      var url = Uri.parse("https://apmmart.in/Dashboard/AppLogin.aspx")
          .replace(queryParameters: queryParams);

      final response = await http.get(url, headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      });

      // Print the raw response body for debugging
      print("Raw Response Body: ${response.body}");

      // Check if the response is in JSON format (if the content type is application/json)
      if (response.statusCode == 200) {
        try {
          // Try to parse the JSON response
          final jsonResponse = json.decode(response.body);

          // Print the parsed JSON response for debugging
          print("Parsed JSON Response: $jsonResponse");

          // Check if the response contains the expected structure
          if (jsonResponse['Status'] == 'True') {
            // Print the data inside the JSON for debugging
            print("Login Data: ${jsonResponse['Data']}");

            // Parse and append login data to the list
            getLoginModelData.add(LoginModel.fromJson(jsonResponse));
            notifyListeners();

            // Save username and password securely
            await _secureStorage.write(key: 'username', value: username);
            await _secureStorage.write(key: 'password', value: password);

            return {
              'success': true,
              'message': 'Login Successful',
              'data': jsonResponse['Data'],
            };
          } else {
            return {
              'success': false,
              'message': jsonResponse['Message'] ?? 'Login failed.',
            };
          }
        } catch (e) {
          // If the response is not JSON, return an error message
          print("Error parsing JSON: $e");
          return {
            'success': false,
            'message': 'Invalid response format. Expected JSON.',
          };
        }
      } else {
        return {
          'success': false,
          'message': 'Server error: ${response.statusCode}',
        };
      }
    } catch (e) {
      print("Error during API call: $e");
      return {
        'success': false,
        'message': 'An error occurred. Please try again.',
      };
    }
  }
}
