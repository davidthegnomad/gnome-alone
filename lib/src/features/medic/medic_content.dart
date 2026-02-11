import 'package:flutter/material.dart';

class MedicGuide {
  final String title;
  final IconData icon;
  final Map<String, List<String>> humanInstructions;
  final Map<String, List<String>> k9Instructions;

  MedicGuide({
    required this.title,
    required this.icon,
    required this.humanInstructions,
    required this.k9Instructions,
  });
}

class MedicContent {
  static final List<MedicGuide> guides = [
    MedicGuide(
      title: 'Wounds & Cuts',
      icon: Icons.colorize,
      humanInstructions: {
        'Step 1: Stop Bleeding': ['Apply firm, direct pressure using a clean cloth or bandage.', 'Maintain pressure for at least 5-10 minutes.'],
        'Step 2: Clean': ['Rinse with clean water if available.', 'Remove debris with sterilized tweezers.'],
        'Step 3: Protect': ['Apply antibiotic ointment if available.', 'Cover with a sterile bandage to prevent infection.'],
      },
      k9Instructions: {
        'Step 1: Control': ['Muzzle the dog if necessary (even gentle dogs may bite when in pain).', 'Apply direct pressure with gauze.'],
        'Step 2: Clean': ['Trim hair around the wound if possible.', 'Flush with saline solution or clean water.'],
        'Step 3: Wrap': ['Apply a light bandage, ensuring it is not too tight.', 'Use a cone (E-collar) to prevent licking.'],
      },
    ),
    MedicGuide(
      title: 'Heat Stroke',
      icon: Icons.sunny,
      humanInstructions: {
        'Symptoms': ['Confusion', 'Deep red skin', 'High body temperature', 'Fast pulse'],
        'Action': ['Move to shade immediately.', 'Apply cool, wet cloths to neck, armpits, and groin.', 'Fan the person.', 'Hydrate with small sips of cool water.'],
      },
      k9Instructions: {
        'Symptoms': ['Excessive panting', 'Bright red gums', 'Lethargy', 'Collapse'],
        'Action': ['Move to shade.', 'Apply cool (not ice cold) water to paws and ears.', 'Offer small amounts of water.', 'Do not submerge in ice water - can cause shock.'],
      },
    ),
    MedicGuide(
      title: 'Broken Bones',
      icon: Icons.schema,
      humanInstructions: {
        'Step 1: Stabilize': ['Do not try to realign the bone.', 'Immobilize the area using a splint (sticks, rolled newspapers).'],
        'Step 2: Ice': ['Apply ice packs to reduce swelling (wrapped in cloth).'],
        'Step 3: Elevate': ['Keep the limb elevated above heart level if possible.'],
      },
      k9Instructions: {
        'Step 1: Restrict': ['Confine the dog to a small space/crate.', 'Do not try to splint unless you have experience, as it can cause more pain.'],
        'Step 2: Support': ['Use a towel as a sling to help the dog walk if the injury is to a hind leg.'],
      },
    ),
    MedicGuide(
      title: 'Snake Bites',
      icon: Icons.bug_report,
      humanInstructions: {
        'Dos': ['Keep the bite area below heart level.', 'Remain calm and still.', 'Note the snake\'s appearance (color/pattern).'],
        'Donts': ['Do not cut the wound.', 'Do not try to suck out the venom.', 'Do not apply a tourniquet.'],
      },
      k9Instructions: {
        'Action': ['Identify the snake if possible (from a safe distance).', 'Keep the dog as still as possible to slow venom spread.', 'Carry the dog to the vehicle/help - do not let them walk.'],
      },
    ),
  ];
}
