import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  double sliderVal = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const Text("Hi this is the settings screen"),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Icon(Icons.heart_broken),
              Icon(Icons.money),
              Slider(
                value: sliderVal,
                onChanged: (double value) {
                  setState(() {
                    sliderVal = value;
                  });
                },
              ),
              Slider(
                value: sliderVal,
                onChanged: (value) {
                  setState(() {
                    sliderVal = value;
                  });
                },
              ),
              Icon(Icons.gas_meter),
            ],
          ),
        ],
      ),
    );
  }
}
