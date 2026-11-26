import 'package:flutter/material.dart';

class AppTextStyle {
  static final filledName = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    // color: Color(0xFF040404),
    color: Colors.black.withValues(alpha: .8),
  );
  static const simpleText = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Color(0xFF040404),
  );
  static const nameStyle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: Colors.black,
  );
  static const addSkillAndResume = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w300,
    color: Color(0xFF6B7280),
  );
  static const findYourNextOpportunity = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w400,
    color: Color(0xFF6B7280),
  );
  static const jobCompany = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: Color(0xFF334E73),
  );
  static const jobTitle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: Color(0xFF102E59),
  );
  static const jobDetail = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: Color(0xFF55708F),
  );
  static const jobTag = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: Color(0xFF2674D9),
  );
}
