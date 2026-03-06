import 'package:flutter/material.dart';
import 'package:mpt_production/models/affirmation_category_model.dart';
import 'package:mpt_production/models/tools_model.dart';
import 'package:mpt_production/screens/affirmations_screen_one.dart';
import 'package:mpt_production/screens/goals_screen.dart';
import 'package:mpt_production/screens/gratitude_screen.dart';
import 'package:mpt_production/screens/health_affirmations_list.dart';
import 'package:mpt_production/screens/hoponopono_screen.dart';
import 'package:mpt_production/screens/journal_screen.dart';
import 'package:mpt_production/screens/magic_notes.dart';
import 'package:mpt_production/screens/me_and_my_life_affirmations_list.dart';
import 'package:mpt_production/screens/meditation_screen.dart';
import 'package:mpt_production/screens/money_affirmations_list.dart';
import 'package:mpt_production/screens/relationship_affirmations_list.dart';
import 'package:mpt_production/screens/vision_board_screen.dart';

class AppConstants {

  static final List<String> moneyAffirmationList = [
    "Money flows to me easily and effortlessly.",
    "I am a magnet for wealth and prosperity.",
    "Abundance is my natural state.",
    "I always have more than enough money.",
    "Wealth constantly flows into my life.",
    "I attract financial opportunities everywhere I go.",
    "My income is constantly increasing.",
    "I am aligned with the energy of abundance.",
    "Money comes to me from multiple sources.",
    "I deserve unlimited prosperity.",
    "My bank account grows daily.",
    "I am open to new streams of income.",
    "Every day I move closer to financial independence.",
    "I am worthy of financial success.",
  ];

  static final List<String> healthAffirmationList = [
    "My body is strong, healthy, and resilient.",
    "I nourish my body with healthy choices.",
    "Every cell in my body vibrates with energy and vitality.",
    "I am grateful for my healthy body.",
    "My immune system is powerful and protects me.",
    "I treat my body with love and respect.",
    "I am getting healthier every day.",
    "My body knows how to heal itself.",
    "I listen to my body and honor its needs.",
    "I have abundant energy to live my best life.",
    "My body responds positively to care and attention.",
    "I choose habits that strengthen my body and mind.",
    "I choose positivity and inner balance."
  ];

  static final List<String> lifeAffirmationList = [
    "Life is happening for me, not against me.",
    "Everything is unfolding in perfect timing.",
    "Good things are coming my way.",
    "I am open to beautiful new experiences.",
    "Life supports me in every possible way.",
    "I attract positivity and meaningful opportunities.",
    "Each day is a fresh start.",
    "I find joy in simple moments.",
    "My future is bright and full of possibilities.",
    "I am creating the life I desire.",
    "I am becoming the best version of myself.",
    "I deserve a life filled with happiness and success.",
    "Amazing things are always possible for me.",
    "I am open to beautiful new experiences."
  ];

  static final List<String> spAffirmationList = [
    "I deserve the love I desire.",
    "I am worthy of commitment and loyalty.",
    "I am always prioritized.",
    "Love comes to me easily.",
    "I am secure and trusting in relationships.",
    "I radiate love and positive energy.",
    "I am deeply lovable.",
    "My SP loves me deeply and genuinely.",
    "I am always on my SP’s mind.",
    "My SP feels a strong emotional connection with me.",
    "Our bond grows stronger every day.",
    "My SP values and appreciates me.",
    "I am the only one my SP truly desires.",
    "We naturally move closer to each other.",
    "My SP chooses me every single day.",
    "My SP wants a committed relationship with me.",
    "We communicate openly and honestly.",
    "Our relationship is healthy and stable.",
    "My SP misses me when we are apart.",
    "My SP reaches out to me consistently.",
    "We understand each other perfectly.",
    "My SP is proud to be with me.",
    "We are aligned in love and future goals.",
    "Everything works out in my favor with my SP.",
    "Our love story is beautiful and lasting."
  ];

  static final List<Widget> navigationWidget = [
    GoalsScreen(),
    MeditationScreen(),
    JournalScreen(),
    AffirmationsScreenOne(),
    VisionBoardScreen(),
    HoponoponoScreen(),
    GratitudeScreen(),
    MagicNotes(),
  ];

  static final List <Widget> premadeAffirmationWidget = [
    MoneyAffirmationsList(),
    HealthAffirmationsList(),
    MeAndMyLifeAffirmationsList(),
    RelationshipAffirmationsList()
  ];

  static final List<ToolsModel> toolConstants = [
    ToolsModel(
      toolId: 0,
      toolName: "Goals",
      toolImagePath: "assets/tools_images/goals.png",
    ),
    ToolsModel(
      toolId: 1,
      toolName: "Meditation",
      toolImagePath: "assets/tools_images/meditation-icon.png",
    ),
    ToolsModel(
      toolId: 2,
      toolName: "Journal",
      toolImagePath: "assets/tools_images/journal.png",
    ),
    ToolsModel(
      toolId: 3,
      toolName: "Affirmation",
      toolImagePath: "assets/tools_images/affirmations.png",
    ),
    ToolsModel(
      toolId: 4,
      toolName: "Vision Board",
      toolImagePath: "assets/tools_images/vision-board.png",
    ),
    ToolsModel(
      toolId: 5,
      toolName: "Hoʻoponopono",
      toolImagePath: "assets/tools_images/ho-pono.png",
    ),
    ToolsModel(
      toolId: 6,
      toolName: "Gratitude",
      toolImagePath: "assets/tools_images/gratitude.png",
    ),
    ToolsModel(
      toolId: 7,
      toolName: "Magic Notes",
      toolImagePath: "assets/tools_images/magic-notepad.png",
    ),
  ];

  static final List<AffirmationCategoryModel> affirmationCategoryConstants = [
    AffirmationCategoryModel(
      affirmationCategoryId: 0,
      affirmationCategoryName: "Money Affirmations",
      affirmationCategoryImagePath:
          "assets/course_images/money_manifest_affirmations.png"
    ),
    AffirmationCategoryModel(
      affirmationCategoryId: 1,
      affirmationCategoryName: "Health Affirmations",
      affirmationCategoryImagePath:
          "assets/course_images/health_affirmation_image.png",
    ),
    AffirmationCategoryModel(
      affirmationCategoryId: 2,
      affirmationCategoryName: "Life Affirmations",
      affirmationCategoryImagePath:
          "assets/course_images/life_affirmations.png",
    ),
    AffirmationCategoryModel(
      affirmationCategoryId: 3,
      affirmationCategoryName: "SP Affirmations",
      affirmationCategoryImagePath:
          "assets/course_images/sp_affirmations.png",
    ),
  ];
}
