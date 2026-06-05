import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:techcelebso/config/models/dummy_data.dart';
import 'package:techcelebso/config/theme/app_theme.dart';
import 'package:techcelebso/config/widgets/barrel_file.dart';

class CreatePostPage extends StatefulWidget {
  const CreatePostPage({super.key});

  @override
  State<CreatePostPage> createState() => _CreatePostPageState();
}

class _CreatePostPageState extends State<CreatePostPage> {
  final _controller = TextEditingController();
  bool _hasImage = false;
  String _selectedAudience = 'Everyone';
  int get _charCount => _controller.text.length;
  static const int _maxChars = 280;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => context.pop(),
        ),
        title: const Text('Create Post'),
        actions: [
          GestureDetector(
            onTap: _charCount > 0 ? () => context.pop() : null,
            child: Container(
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                gradient: _charCount > 0 ? AppTheme.brandGradient : null,
                color: _charCount > 0 ? null : AppTheme.bgSurface,
                borderRadius: BorderRadius.circular(20),
                boxShadow: _charCount > 0
                    ? [
                        BoxShadow(
                          color: AppTheme.primary.withValues(alpha: 0.35),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ]
                    : null,
              ),
              child: Text(
                'Post',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: _charCount > 0 ? Colors.white : AppTheme.textMuted,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              physics: const BouncingScrollPhysics(),
              children: [
                // Author
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppAvatar(
                      url: DummyData.currentUser.avatar,
                      radius: 22,
                      showBorder: true,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                DummyData.currentUser.name,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(width: 8),
                              // Audience picker
                              GestureDetector(
                                onTap: _showAudiencePicker,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: AppTheme.primaryLight
                                        .withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                        color: AppTheme.primary
                                            .withValues(alpha: 0.4)),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        _selectedAudience,
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: AppTheme.primary,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(width: 3),
                                      const Icon(
                                          Icons.keyboard_arrow_down_rounded,
                                          color: AppTheme.primary,
                                          size: 14),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),

                          // Text field
                          TextField(
                            controller: _controller,
                            maxLines: null,
                            maxLength: _maxChars,
                            onChanged: (_) => setState(() {}),
                            style: const TextStyle(
                              fontSize: 16,
                              color: AppTheme.textPrimary,
                              height: 1.5,
                            ),
                            decoration: const InputDecoration(
                              hintText: "What's on your mind?",
                              hintStyle: TextStyle(
                                fontSize: 16,
                                color: AppTheme.textMuted,
                              ),
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              counterText: '',
                              contentPadding: EdgeInsets.zero,
                              fillColor: Colors.transparent,
                              filled: false,
                            ),
                            autofocus: true,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                // Image preview placeholder
                if (_hasImage) ...[
                  const SizedBox(height: 16),
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(
                          'https://picsum.photos/seed/create1/800/500',
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: 200,
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: GestureDetector(
                          onTap: () => setState(() => _hasImage = false),
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.6),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.close,
                                color: Colors.white, size: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],

                const SizedBox(height: 20),

                // Topics/Tags
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: ['#flutter', '#design', '#tech', '#mobile', '#ux']
                      .map(
                        (tag) => GestureDetector(
                          onTap: () {
                            _controller.text += ' $tag ';
                            setState(() {});
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppTheme.bgSurface,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: AppTheme.divider),
                            ),
                            child: Text(
                              tag,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppTheme.primary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),

          // Bottom toolbar
          Container(
            padding: EdgeInsets.fromLTRB(
              8,
              8,
              16,
              8 + MediaQuery.of(context).viewInsets.bottom,
            ),
            decoration: const BoxDecoration(
              color: AppTheme.bgCard,
              border: Border(top: BorderSide(color: AppTheme.divider)),
            ),
            child: Row(
              children: [
                _ToolbarButton(
                  icon: Icons.image_outlined,
                  onTap: () => setState(() => _hasImage = !_hasImage),
                  active: _hasImage,
                ),
                _ToolbarButton(icon: Icons.gif_box_outlined, onTap: () {}),
                _ToolbarButton(icon: Icons.poll_outlined, onTap: () {}),
                _ToolbarButton(icon: Icons.location_on_outlined, onTap: () {}),
                _ToolbarButton(
                    icon: Icons.emoji_emotions_outlined, onTap: () {}),
                const Spacer(),
                // Char counter
                if (_charCount > 0) ...[
                  SizedBox(
                    width: 30,
                    height: 30,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircularProgressIndicator(
                          value: _charCount / _maxChars,
                          strokeWidth: 2.5,
                          backgroundColor: AppTheme.bgSurface,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            _charCount > _maxChars * 0.8
                                ? AppTheme.accent
                                : AppTheme.primary,
                          ),
                        ),
                        if (_charCount > _maxChars * 0.7)
                          Text(
                            '${_maxChars - _charCount}',
                            style: TextStyle(
                              fontSize: 9,
                              color: _charCount > _maxChars * 0.8
                                  ? AppTheme.accent
                                  : AppTheme.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(width: 1, height: 24, color: AppTheme.divider),
                  const SizedBox(width: 8),
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppTheme.primary),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.add_rounded,
                        color: AppTheme.primary, size: 16),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showAudiencePicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.bgCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.textMuted,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text('Who can see this?',
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 16),
            ...['Everyone', 'Followers only', 'Close friends', 'Only me'].map(
              (opt) => ListTile(
                title: Text(opt, style: Theme.of(context).textTheme.bodyLarge),
                trailing: _selectedAudience == opt
                    ? const Icon(Icons.check_circle_rounded,
                        color: AppTheme.primary)
                    : null,
                onTap: () {
                  setState(() => _selectedAudience = opt);
                  context.pop();
                },
                contentPadding: EdgeInsets.zero,
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

class _ToolbarButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final bool active;

  const _ToolbarButton({required this.icon, this.onTap, this.active = false});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        icon,
        color: active ? AppTheme.primary : AppTheme.iconDefault,
        size: 22,
      ),
      onPressed: onTap,
    );
  }
}
