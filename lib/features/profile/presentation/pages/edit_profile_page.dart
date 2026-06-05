import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';

import 'package:techcelebso/config/models/dummy_data.dart';
import 'package:techcelebso/config/theme/app_theme.dart';
import 'package:techcelebso/config/widgets/barrel_file.dart';

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = DummyData.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => context.pop(),
        ),
        actions: [
          GestureDetector(
            onTap: () => context.pop(),
            child: Container(
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
              decoration: BoxDecoration(
                gradient: AppTheme.brandGradient,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Save',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        physics: const BouncingScrollPhysics(),
        children: [
          // Avatar edit
          Center(
            child: Stack(
              children: [
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppTheme.brandGradient,
                  ),
                  child: CircleAvatar(
                    radius: 48,
                    backgroundImage: CachedNetworkImageProvider(user.avatar),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      gradient: AppTheme.brandGradient,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppTheme.bgDark, width: 2),
                    ),
                    child: const Icon(Icons.camera_alt_rounded,
                        color: Colors.white, size: 16),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const Center(
            child: Text(
              'Change Profile Photo',
              style: TextStyle(
                fontSize: 13,
                color: AppTheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 28),

          // Form fields
          _FormSection(
            title: 'Basic Info',
            children: [
              AppTextField(
                hint: 'Full name',
                label: 'Name',
                prefixIcon: Icons.person_outline_rounded,
                controller: TextEditingController(text: user.name),
              ),
              const SizedBox(height: 14),
              AppTextField(
                hint: 'Username',
                label: 'Username',
                prefixIcon: Icons.alternate_email_rounded,
                controller: TextEditingController(text: user.username),
              ),
              const SizedBox(height: 14),
              AppTextField(
                hint: 'Tell people about yourself',
                label: 'Bio',
                prefixIcon: Icons.info_outline_rounded,
                maxLines: 3,
                controller: TextEditingController(text: user.bio),
              ),
            ],
          ),

          const SizedBox(height: 24),

          _FormSection(
            title: 'Contact',
            children: [
              AppTextField(
                hint: 'Email address',
                label: 'Email',
                prefixIcon: Icons.mail_outline_rounded,
                keyboardType: TextInputType.emailAddress,
                controller:
                    TextEditingController(text: 'alex.rivera@email.com'),
              ),
              const SizedBox(height: 14),
              AppTextField(
                hint: 'Website URL',
                label: 'Website',
                prefixIcon: Icons.link_rounded,
                controller:
                    TextEditingController(text: 'https://alexrivera.dev'),
              ),
              const SizedBox(height: 14),
              AppTextField(
                hint: 'Your location',
                label: 'Location',
                prefixIcon: Icons.location_on_outlined,
                controller: TextEditingController(text: 'San Francisco, CA'),
              ),
            ],
          ),

          const SizedBox(height: 24),

          const _FormSection(
            title: 'Privacy',
            children: [
              _ToggleRow(
                label: 'Private Account',
                subtitle: 'Only approved followers can see your posts',
                value: false,
              ),
              Divider(color: AppTheme.divider, height: 1),
              _ToggleRow(
                label: 'Show Activity Status',
                subtitle: 'Let others see when you\'re active',
                value: true,
              ),
            ],
          ),

          const SizedBox(height: 32),

          // Danger zone
          Container(
            decoration: BoxDecoration(
              color: AppTheme.bgCard,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.accent.withValues(alpha: 0.3)),
            ),
            child: const Column(
              children: [
                _DangerRow(
                    label: 'Change Password', icon: Icons.lock_outline_rounded),
                Divider(color: AppTheme.divider, height: 1),
                _DangerRow(
                    label: 'Deactivate Account',
                    icon: Icons.pause_circle_outline_rounded),
              ],
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

class _FormSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _FormSection({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppTheme.textSecondary,
                fontSize: 12,
                letterSpacing: 1,
              ),
        ),
        const SizedBox(height: 12),
        ...children,
      ],
    );
  }
}

class _ToggleRow extends StatefulWidget {
  final String label;
  final String subtitle;
  final bool value;

  const _ToggleRow({
    required this.label,
    required this.subtitle,
    required this.value,
  });

  @override
  State<_ToggleRow> createState() => _ToggleRowState();
}

class _ToggleRowState extends State<_ToggleRow> {
  late bool _value;

  @override
  void initState() {
    super.initState();
    _value = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(color: AppTheme.bgCard),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.label,
                    style: Theme.of(context).textTheme.bodyLarge),
                const SizedBox(height: 2),
                Text(widget.subtitle,
                    style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          Switch(
            value: _value,
            onChanged: (v) => setState(() => _value = v),
            activeThumbColor: AppTheme.primary,
            activeTrackColor: AppTheme.primaryLight.withValues(alpha: 0.3),
          ),
        ],
      ),
    );
  }
}

class _DangerRow extends StatelessWidget {
  final String label;
  final IconData icon;

  const _DangerRow({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.accent, size: 20),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.accent,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(),
          const Icon(Icons.chevron_right_rounded,
              color: AppTheme.accent, size: 20),
        ],
      ),
    );
  }
}
