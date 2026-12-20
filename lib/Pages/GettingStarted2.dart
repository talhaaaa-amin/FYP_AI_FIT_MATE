import 'dart:math' as math;

import 'package:ai_fitmate/Pages/Login.dart';
import 'package:ai_fitmate/Pages/SignUp.dart';
import 'package:flutter/material.dart';
import 'package:ai_fitmate/theme/theme.dart';

class GettingStarted2 extends StatelessWidget {
  const GettingStarted2({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = math.min(MediaQuery.of(context).size.width, 640.0);

    return Scaffold(
      backgroundColor: FitMateColors.canvas,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.05,
            vertical: 8,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.local_fire_department,
                    color: Color(0xFFCDFF00),
                    size: math.min(screenWidth * 0.07, 40.0),
                  ),
                  SizedBox(width: 6),
                  Text(
                    "AI FitMate",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: math.min(screenWidth * 0.055, 30.0),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Text(
                "Getting Started",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: math.min(screenWidth * 0.055, 30.0),
                ),
              ),
              SizedBox(height: 6),
              Text(
                "Your AI-powered fitness companion for smarter workouts, real-time posture correction, and adaptive plans.",
                style: TextStyle(
                  fontSize: math.min(screenWidth * 0.037, 14.0),
                  color: FitMateColors.textSecondary,
                  height: 1.3,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 16),
              Container(
                width: double.infinity,
                height: math.max(140.0, math.min(screenWidth * 0.32, 210.0)),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF1a2332), Color(0xFF0f1419)],
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    'lib/images/GettingStarted1.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Icon(
                          Icons.fitness_center,
                          size: 48,
                          color: FitMateColors.textMuted,
                        ),
                      );
                    },
                  ),
                ),
              ),
              SizedBox(height: 12),
              _buildFeatureCard(
                context,
                icon: Icons.person_add_outlined,
                title: "Create your account",
                subtitle: "Sign up to personalize your program.",
              ),
              SizedBox(height: 8),
              _buildFeatureCard(
                context,
                icon: Icons.crop_free,
                title: "Enable posture coach",
                subtitle: "Get real-time form feedback using camera.",
              ),
              SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => SignUp()),
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFCDFF00),
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    "Continue",
                    style: TextStyle(
                      fontSize: math.min(screenWidth * 0.045, 22.0),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 2),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                      (route) => false,
                    );
                  },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size(0, 32),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    "I already have an account",
                    style: TextStyle(
                      color: FitMateColors.textSecondary,
                      fontSize: math.min(screenWidth * 0.038, 18.0),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    final screenWidth = math.min(MediaQuery.of(context).size.width, 640.0);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.035,
        vertical: math.min(screenWidth * 0.03, 7.0),
      ),
      decoration: BoxDecoration(
        color: FitMateColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: FitMateColors.border, width: 1),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: Colors.white,
            size: math.min(screenWidth * 0.065, 28.0),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: math.min(screenWidth * 0.041, 18.0),
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: FitMateColors.textSecondary,
                    fontSize: math.min(screenWidth * 0.033, 14.0),
                    height: 1.25,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
