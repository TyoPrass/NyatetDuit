import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../constant/color.dart';

import 'section/logout_button.dart';
import 'section/profile_header.dart';
import 'section/profile_help_section.dart';
import 'section/profile_info_card.dart';
import 'section/profile_settings_section.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.neutralLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              ProfileHeader(),
              SizedBox(height: 20),
              ProfileInfoCard(),
              SizedBox(height: 24),
              ProfileSettingsSection(),
              SizedBox(height: 24),
              ProfileHelpSection(),
              SizedBox(height: 20),
              LogoutButton(),
            ],
          ),
        ),
      ),
    );
  }
}
