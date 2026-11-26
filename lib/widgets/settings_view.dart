import 'package:flutter/material.dart';
import 'package:job_hive/features/profile/models/profile_model.dart';

class SettingsView extends StatelessWidget {
  SettingsView({super.key});

  final List<SettingsOptions> settingLists = [
    SettingsOptions(
      icon: Icons.account_circle_outlined,
      title: 'Personal Information',
    ),
    SettingsOptions(
      icon: Icons.assignment_turned_in_outlined,
      title: 'Applied Jobs',
    ),
    SettingsOptions(icon: Icons.bookmark_border, title: 'Saved Jobs'),
    SettingsOptions(icon: Icons.support_agent, title: 'Help and Support'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        final item = settingLists[index];
        return Card(
          child: ListTile(
            leading: Icon(item.icon, color: Colors.black, size: 23),
            title: Text(
              item.title,
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),
            ),
            trailing: const Icon(
              Icons.chevron_right,
              size: 23,
              color: Colors.black,
            ),
          ),
        );
      },
      itemCount: settingLists.length,
    );
  }
}
