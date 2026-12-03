import 'package:flutter/material.dart';
import 'package:kazumi/pages/onboarding/onboarding_step_layout.dart';

class UpdateSourceStep extends StatelessWidget {
  const UpdateSourceStep({
    super.key,
    required this.useGithubUpdate,
    required this.onChanged,
  });

  final bool useGithubUpdate;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => OnboardingStepLayout(
        leading: const OnboardingStepIcon(
          icon: Icons.system_update_rounded,
          shape: OnboardingIconShape.cookie,
        ),
        title: '以你的方式更新',
        subtitle: '选择在应用内检查 GitHub 更新，或由 F-Droid 商店管理。',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _OptionCard(
              icon: Icons.rocket_launch_rounded,
              title: 'GitHub',
              description: '在应用内检查并获取新版本，适合大多数用户。',
              selected: useGithubUpdate,
              recommended: true,
              onTap: () => onChanged(true),
            ),
            const SizedBox(height: 12),
            _OptionCard(
              icon: Icons.storefront_rounded,
              title: 'F-Droid',
              description: '由 F-Droid 商店管理更新，应用内不再自动检查。',
              selected: !useGithubUpdate,
              onTap: () => onChanged(false),
            ),
            const OnboardingHint(text: '可在「设置 → 更新设置」中调整。'),
          ],
        ),
      );
}

class _OptionCard extends StatefulWidget {
  const _OptionCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.selected,
    required this.onTap,
    this.recommended = false,
  });

  final IconData icon;
  final String title;
  final String description;
  final bool selected;
  final VoidCallback onTap;
  final bool recommended;

  @override
  State<_OptionCard> createState() => _OptionCardState();
}

class _OptionCardState extends State<_OptionCard> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final selected = widget.selected;
    final foreground =
        selected ? colors.onSecondaryContainer : colors.onSurface;
    return AnimatedContainer(
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 250),
      curve: Curves.easeInOutCubicEmphasized,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color:
            selected ? colors.secondaryContainer : colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(selected ? 20 : 28),
        border: Border.all(
          color: _focused
              ? colors.primary
              : (selected ? colors.secondary : Colors.transparent),
          width: _focused ? 3 : 2,
        ),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: widget.onTap,
          onFocusChange: (focused) => setState(() => _focused = focused),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              children: [
                Icon(widget.icon, size: 28, color: foreground),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 10,
                        runSpacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(widget.title,
                              style: theme.textTheme.titleLarge?.copyWith(
                                  color: foreground,
                                  fontWeight: FontWeight.w700)),
                          if (widget.recommended)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: ShapeDecoration(
                                  color: colors.tertiaryContainer,
                                  shape: const StadiumBorder()),
                              child: Text('推荐',
                                  style: theme.textTheme.labelMedium?.copyWith(
                                      color: colors.onTertiaryContainer)),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(widget.description,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: selected
                                ? foreground
                                : colors.onSurfaceVariant,
                            height: 1.5,
                          )),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Icon(
                  selected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  color: selected ? colors.primary : colors.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
