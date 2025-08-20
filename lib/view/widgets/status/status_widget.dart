import 'package:flutter/material.dart';
import 'package:whats_app_demo/model/status/status_model.dart';

class StatusWidget extends StatelessWidget {
  const StatusWidget({super.key, required this.statusModel, this.onTap});

  final StatusModel statusModel;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.green[600], // keep WhatsApp style border
            child: InkWell(
              onTap: onTap,
              child: CircleAvatar(
                radius: 25,
                backgroundImage: AssetImage(statusModel.avatarImage),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Name text (adapts to light/dark mode)
              Text(
                statusModel.name,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                  color: Theme.of(context).textTheme.bodyLarge!.color,
                ),
              ),
              const SizedBox(height: 5),

              /// Time text (secondary color in both modes)
              Text(
                statusModel.time,
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.grey[400]   // light grey in dark mode
                      : Colors.grey[600],  // darker grey in light mode
                ),
              ),

            ],
          ),
        ],
      ),
    );
  }
}

List<StatusModel> status = [
  StatusModel(
    name: 'Jimmy',
    time: '1h ago',
    avatarImage:
    'assets/images/WhatsApp Image 2025-08-19 at 17.15.12_a8e941d8.jpg',
  ),
  StatusModel(
    name: 'Mazen',
    time: '3h ago',
    avatarImage:
    'assets/images/WhatsApp Image 2025-08-19 at 17.15.12_4298baea.jpg',
  ),
];
