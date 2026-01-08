// import 'package:apm_app/Screens/Recharge_Webview.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// import 'package:provider/provider.dart';
// import '../provider/recharge_provider.dart';
//
// class LoginScreen extends StatefulWidget {
//   @override
//   _LoginScreenState createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//   final TextEditingController _usernameController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final FlutterSecureStorage _secureStorage = FlutterSecureStorage();
//   bool _isPasswordVisible = false;
//   bool _isLoading = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _loadSavedCredentials();
//   }
//
//   Future<void> _loadSavedCredentials() async {
//     final username = await _secureStorage.read(key: 'username');
//     final password = await _secureStorage.read(key: 'password');
//     if (username != null && password != null) {
//       setState(() {
//         _usernameController.text = username;
//         _passwordController.text = password;
//       });
//     }
//   }
//
//   void _togglePasswordVisibility() {
//     setState(() {
//       _isPasswordVisible = !_isPasswordVisible;
//     });
//   }
//
//   Future<void> _handleLogin() async {
//     final username = _usernameController.text.trim();
//     final password = _passwordController.text.trim();
//
//     if (username.isEmpty || password.isEmpty) {
//       _showMessage('Please fill in all fields');
//       return;
//     }
//
//     setState(() {
//       _isLoading = true;
//     });
//
//     try {
//       final loginProvider = Provider.of<LoginProvider>(context, listen: false);
//       final result = await loginProvider.login(username, password);
//
//       setState(() {
//         _isLoading = false;
//       });
//
//       if (result['success'] == true) {
//         final data = result['data'];
//         if (data != null && data.isNotEmpty) {
//           final loginApiUrl = data[0]['LoginAPI'];
//           if (loginApiUrl != null) {
//             Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => AgwWebScreen(), // Navigating to AgwWebScreen
//               ),
//             );
//           } else {
//             _showMessage('Invalid login data.');
//           }
//         } else {
//           _showMessage('No user data found.');
//         }
//       } else {
//         _showMessage(result['message'] ?? 'Login failed.');
//       }
//     } catch (e) {
//       setState(() {
//         _isLoading = false;
//       });
//       _showMessage('An error occurred: $e');
//       print("Error during login: $e");
//     }
//   }
//
//   void _showMessage(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: Colors.orange,
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final screenHeight = MediaQuery.of(context).size.height;
//     final screenWidth = MediaQuery.of(context).size.width;
//
//     return Scaffold(
//       backgroundColor: Color(0xFF54A3BE),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             // Top section with image and curve
//             ClipPath(
//               clipper: TopCurveClipper(),
//               child: Container(
//                 width: screenWidth,
//                 height: screenHeight * 0.7, // Adjust the height of the image section
//                 decoration: BoxDecoration(
//                   image: DecorationImage(
//                     image: AssetImage('assets/login.png'),
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//             ),
//
//             // Bottom section with login form in the screen background
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 32, vertical: 40),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   // Logo
//                   Container(
//                     width: 120,
//                     height: 120,
//                     decoration: BoxDecoration(
//                       color: Color(0xFF54A3BE),
//                       image: DecorationImage(
//                         image: AssetImage('assets/apm.png'),
//                         fit: BoxFit.fitWidth,
//                       ),
//                       border: Border.all(color: Colors.white, width: 4),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   SizedBox(height: screenHeight * 0.03),
//
//                   // Heading text
//                   Text(
//                     "Login",
//                     style: TextStyle(
//                       fontSize: 32,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                   SizedBox(height: screenHeight * 0.03),
//
//                   // Username input
//                   TextField(
//                     controller: _usernameController,
//                     decoration: InputDecoration(
//                       prefixIcon: Icon(Icons.person, color: Color(0xFF8DC133)),
//                       hintText: "Username",
//                       filled: true,
//                       fillColor: Colors.white,
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.orange),
//                       ),
//                       enabledBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.black),
//                       ),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10),
//                         borderSide: BorderSide(color: Color(0xFF8DC133), width: 2),
//                       ),
//                       contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
//                     ),
//                   ),
//                   SizedBox(height: 16),
//
//                   // Password input
//                   TextField(
//                     controller: _passwordController,
//                     obscureText: !_isPasswordVisible,
//                     decoration: InputDecoration(
//                       prefixIcon: Icon(Icons.lock, color: Color(0xFF8DC133)),
//                       suffixIcon: IconButton(
//                         icon: Icon(
//                           _isPasswordVisible
//                               ? Icons.visibility
//                               : Icons.visibility_off,
//                           color: Colors.grey,
//                         ),
//                         onPressed: _togglePasswordVisibility,
//                       ),
//                       hintText: "Password",
//                       filled: true,
//                       fillColor: Colors.white,
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.orange),
//                       ),
//                       enabledBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.black),
//                       ),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10),
//                         borderSide: BorderSide(color: Color(0xFF8DC133), width: 2),
//                       ),
//                       contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
//                     ),
//                   ),
//                   SizedBox(height: screenHeight * 0.05),
//
//                   // Login Button
//                   SizedBox(
//                     width: screenWidth * 0.8,
//                     height: 55,
//                     child: ElevatedButton(
//                       onPressed: _isLoading ? null : _handleLogin,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Color(0xFFF47B25),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                         elevation: 10,
//                       ),
//                       child: _isLoading
//                           ? CircularProgressIndicator(color: Colors.white)
//                           : Text(
//                         "Login",
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class TopCurveClipper extends CustomClipper<Path> {
//   @override
//   Path getClip(Size size) {
//     Path path = Path();
//     path.lineTo(0, 0);
//     path.lineTo(0, size.height * 0.6);
//     path.quadraticBezierTo(size.width / 2, size.height * 0.8, size.width, size.height * 0.6);
//     path.lineTo(size.width, 0);
//     path.close();
//     return path;
//   }
//
//   @override
//   bool shouldReclip(CustomClipper<Path> oldClipper) {
//     return false;
//   }
// }

import 'package:apm_app/Screens/Recharge_Webview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';
import '../provider/recharge_provider.dart';
import 'Distributor_wb_screen.dart';

class RechargeLoginScreen extends StatefulWidget {
  const RechargeLoginScreen({super.key});

  @override
  State<RechargeLoginScreen> createState() => _RechargeLoginScreenState();
}

class _RechargeLoginScreenState extends State<RechargeLoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();
  bool _isPasswordVisible = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadSavedCredentials();
  }

  Future<void> _loadSavedCredentials() async {
    final username = await _secureStorage.read(key: 'username');
    final password = await _secureStorage.read(key: 'password');
    if (username != null && password != null) {
      setState(() {
        _usernameController.text = username;
        _passwordController.text = password;
      });
    }
  }

  void _togglePasswordVisibility() {
    setState(() {
      _isPasswordVisible = !_isPasswordVisible;
    });
  }

  Future<void> _handleLogin() async {
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      _showMessage('Please fill in all fields');
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final loginProvider = Provider.of<LoginProvider>(context, listen: false);
      final result = await loginProvider.login(username, password);

      setState(() {
        _isLoading = false;
      });

      if (result['success'] == true) {
        final data = result['data'];
        if (data != null && data.isNotEmpty) {
          final loginApiUrl = data[0]['LoginAPI'];
          if (loginApiUrl != null) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => RechargeWebScreen(),
              ),
            );
          } else {
            _showMessage('Invalid login data.');
          }
        } else {
          _showMessage('No user data found.');
        }
      } else {
        _showMessage(result['message'] ?? 'Login failed.');
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      _showMessage('An error occurred: $e');
      print("Error during login: $e");
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.orange,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Container(
                height: size.height * 0.5,
                width: size.width,
                child: Image.asset(
                  "assets/12345.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Container(
              width: size.width,
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                children: [
                  // Stylish "Login" text above the username field
                  Text(
                    'LOGIN',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3c8b79), // A stylish color
                      //letterSpacing: 2.0, // Adding spacing between letters
                    ),
                  ),
                  SizedBox(height: 20),
                  // Username input field
                  TextField(
                    controller: _usernameController,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.person, color: Color(0xFF3c8b79)),
                      hintText: "Username",
                      filled: true,
                      fillColor: Colors.white,
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.orange),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Color(0xFF8DC133), width: 2),
                      ),
                      contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                    ),
                  ),
                  SizedBox(height: 16),
                  // Password input field
                  TextField(
                    controller: _passwordController,
                    obscureText: !_isPasswordVisible,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.lock, color: Color(0xFF3c8b79)),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: Colors.grey,
                        ),
                        onPressed: _togglePasswordVisibility,
                      ),
                      hintText: "Password",
                      filled: true,
                      fillColor: Colors.white,
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.orange),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Color(0xFF8DC133), width: 2),
                      ),
                      contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                    ),
                  ),
                  SizedBox(height: 32),
                  // Login Button
                  SizedBox(
                    width: size.width * 0.9, // Make the button the same width as the text field
                    height: 55,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _handleLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFF47B25), // Update background color
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10),
                            topRight: Radius.circular(10),
                            bottomLeft: Radius.circular(10),
                            bottomRight: Radius.circular(10), // Only the top 3 corners are rounded
                          ),
                        ),
                        elevation: 10,
                      ),
                      child: _isLoading
                          ? CircularProgressIndicator(color: Colors.white)
                          : Text(
                        "Login",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

