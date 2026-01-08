
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';
import '../provider/distributor_provider.dart';
import 'Distributor_wb_screen.dart';


class DistributorLoginScreen extends StatefulWidget {
  const DistributorLoginScreen({super.key});

  @override
  State<DistributorLoginScreen> createState() => _DistributorLoginScreenState();
}

class _DistributorLoginScreenState extends State<DistributorLoginScreen> {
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
      final loginProvider = Provider.of<DistributorVendorProvider>(context, listen: false);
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
                builder: (context) => AgwWebScreen(),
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
                  "assets/new2.png",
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
                    width: size.width, // Full width for the button
                    height: 55,
                    child: GestureDetector(
                      onTap: _isLoading ? null : _handleLogin,  // Handle tap action
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          gradient: LinearGradient(
                            colors: [
                              Color(0xFF45B4BF), // First color
                              Color(0xFF90C973), // Second color
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Center(
                          child: _isLoading
                              ? CircularProgressIndicator(color: Colors.white)
                              : Text(
                            "Login",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white, // Text color on gradient background
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    width: size.width, // Full width for the button
                    height: 55,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => WebviewDownloadTest(
                              url: 'https://www.apmmart.in/Dashboard/NewJoining2.aspx',
                            ),
                          ),
                        );
                      },
// Handle tap action
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          gradient: LinearGradient(
                            colors: [
                              Color(0xFF45B4BF), // First color
                              Color(0xFF90C973), // Second color
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Center(
                          child:
                              Text(
                            "Register",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white, // Text color on gradient background
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WebviewDownloadTest extends StatefulWidget {
  final InAppWebViewController? preloadedController;
  final String url; // 👈 Accept URL

  const WebviewDownloadTest({
    super.key,
    this.preloadedController,
    required this.url,
  });

  @override
  State<WebviewDownloadTest> createState() => _WebviewDownloadTestState();
}
class _WebviewDownloadTestState extends State<WebviewDownloadTest> {
  InAppWebViewController? _webViewController;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Register"),
        backgroundColor: const Color(0xFF66C195), // Matching color
        foregroundColor: Colors.white, // Ensure text/icons are visible
      ),
      body: InAppWebView(
        initialUrlRequest: URLRequest(url: WebUri(widget.url)),
        initialSettings: InAppWebViewSettings(
          supportZoom: false,
          builtInZoomControls: false,
          displayZoomControls: false,
          javaScriptEnabled: true,
          useWideViewPort: true,
          loadWithOverviewMode: true,
        ),
        onWebViewCreated: (controller) {
          _webViewController = controller;

          // Disable zoom by injecting a viewport meta tag
          controller.evaluateJavascript(source: """
      var meta = document.createElement('meta');
      meta.name = 'viewport';
      meta.content = 'width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no';
      document.getElementsByTagName('head')[0].appendChild(meta);
    """);
        },
      ),


    );
  }
}
