import 'package:flutter/material.dart';

class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Checkmark Icon
        Container(
          padding: const EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: const Color(0xFFC7EBE5), // Light mint border
              width: 3,
            ),
          ),
          child: const Icon(
            Icons.check,
            size: 60,
            color: Color(0xFF55A99B), // Teal/mint color for the check
          ),
        ),
        const SizedBox(height: 20),
        
      
        const Text(
          'No tasks yet',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 5),
        
        // Instruction text
        const Text(
          'Add a task to get started',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}