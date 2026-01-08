import 'package:apm_app/Screens/app_theme.dart';
import 'package:apm_app/Screens/distributor_login_screen.dart';
import 'package:apm_app/screens/recharge_login_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomerSelectionScreen extends StatefulWidget {
  const CustomerSelectionScreen({super.key});

  @override
  State<CustomerSelectionScreen> createState() => _CustomerSelectionScreenState();
}

class _CustomerSelectionScreenState extends State<CustomerSelectionScreen> {
  int? selectedOption;  // Track the selected option (null initially)

  bool _isLoading = false;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.blueGrey[50],
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF45B4BF), Color(0xFF90C973)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AppTheme.verticalSpacing(mul: 5),
                // Logo at the top
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(50),
                    child: Image.asset(
                      'assets/apm.png',  // Ensure that you have 'apm.png' in your assets folder
                      height: 150,  // Set the desired height for the image
                      width: 150,   // Set the desired width for the image
                    ),
                  ),
                ),
                AppTheme.verticalSpacing(mul: 5),

                // Card for the "I want to..." options
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      width: 400,
                      height: 280,  // Increased height to accommodate the options
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start, // Align to start
                        children: [
                          AppTheme.verticalSpacing(mul: 4),
                          const Padding(
                            padding: EdgeInsets.only(left: 8.0), // Padding for better alignment
                            child: Text(
                              'I want to...',
                              style: TextStyle(fontSize: 30, fontWeight: FontWeight.w400, color: Colors.teal),
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Option 1: Recharge Mobile DTH with Radio Button
                          Row(
                            children: [
                              Radio<int>(
                                value: 1,  // Unique value for this option
                                groupValue: selectedOption, activeColor: Colors.green,
                                onChanged: (int? value) {
                                  setState(() {
                                    selectedOption = value; // Set selected option
                                  });
                                },
                              ),
                              const Text("Recharge my Mobile DTH...", style: TextStyle(fontSize: 15)),
                            ],
                          ),

                          // Option 2: Explore Distributor with Radio Button
                          Row(
                            children: [
                              Radio<int>(
                                value: 2,  // Unique value for this option
                                groupValue: selectedOption, activeColor: Colors.green,
                                onChanged: (int? value) {
                                  setState(() {
                                    selectedOption = value; // Set selected option
                                  });
                                },
                              ),
                              const Text("Explore my Distributor account", style: TextStyle(fontSize: 15)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Spacer pushes the button to the bottom of the screen
                const Spacer(),

                // Continue Button placed at the absolute bottom
                ElevatedButton(
                  onPressed: ()async{
                    // Check if exactly one option is selected
                    if (selectedOption != null) {
                      setState(() {
                        _isLoading = true;  // Start loading
                      });
                      await Future.delayed(Duration(seconds: 2)); // Simulate API call
                      if (selectedOption == 1) {
                        // Navigate to RechargeLoginScreen
                        Navigator.push(context,MaterialPageRoute(builder:(context)=>RechargeLoginScreen()));  // Adjust route to navigate to RechargeLoginScreen
                      } else if (selectedOption == 2) {
                        // Navigate to DistributorLoginScreen
                        Navigator.push(context,MaterialPageRoute(builder:(context)=>DistributorLoginScreen()));   // Adjust route to navigate to DistributorLoginScreen
                      }
                      setState(() {
                        _isLoading = false;  // Stop loading after navigation
                      });
                    } else {
                      // Show an alert if no option is selected
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please select an option."),
                        ),
                      );
                    }
                  },
                  child: const Text('Continue....', style: TextStyle(color: Colors.white, fontSize: 15)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(2),
                    ),
                    minimumSize: const Size(double.infinity, 50),  // Full-width button
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
