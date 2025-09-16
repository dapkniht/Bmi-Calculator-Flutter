import 'package:bmi_calculator/constants/colors.dart';
import 'package:flutter/material.dart';

AppBar myAppbar = AppBar(
  backgroundColor: selectedBackground,
  centerTitle: true,
  shadowColor: Colors.black,
  elevation: 4,
  leading: const SizedBox(),
  title: const Text(
    "BMI Calculator",
    style:
        TextStyle(color: textColor, fontSize: 20, fontWeight: FontWeight.w500),
  ),
);
