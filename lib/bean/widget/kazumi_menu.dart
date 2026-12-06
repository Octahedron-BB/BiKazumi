import 'package:flutter/material.dart';

typedef KazumiMenuBuilder =
    Widget Function(BuildContext context, VoidCallback? toggle);

const _menuItemStyle = ButtonStyle(
  minimumSize: WidgetStatePropertyAll(Size(144, 48)),
  padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 16)),
  alignment: AlignmentDirectional.centerStart,
  visualDensity: VisualDensity.standard,
);

class KazumiMenuButton extends StatefulWidget {
  const KazumiMenuButton({
    super.key,
    required this.builder,
    required this.menuChildren,
    this.controller,
    this.enabled = true,
    this.animated = false,
    this.crossAxisUnconstrained = true,
    this.onOpen,
    this.onClose,
    this.style,
  });

  final KazumiMenuBuilder builder;
  final List<Widget> menuChildren;
  final MenuController? controller;
  final bool enabled;

  /// Opt in only for menus that previously animated.
  final bool animated;
  final bool crossAxisUnconstrained;
  final VoidCallback? onOpen;
  final VoidCallback? onClose;
  final MenuStyle? style;

  @override
  State<KazumiMenuButton> createState() => _KazumiMenuButtonState();
}

class _KazumiMenuButtonState extends State<KazumiMenuButton> {
  final _internalController = MenuController();
  LocalHistoryEntry? _historyEntry;

  MenuController get _effectiveController =>
      widget.controller ?? _internalController;

  void _handleOpen() {
    if (_historyEntry == null) {
      final route = ModalRoute.of(context);
      if (route != null) {
        final entry = LocalHistoryEntry(
          onRemove: () {
            _historyEntry = null;
            if (mounted && _effectiveController.isOpen) {
              _effectiveController.close();
            }
          },
        );
        _historyEntry = entry;
        route.addLocalHistoryEntry(entry);
      }
    }
    widget.onOpen?.call();
  }

  void _handleClose() {
    final entry = _historyEntry;
    _historyEntry = null;
    entry?.remove();
    widget.onClose?.call();
  }

  @override
  void dispose() {
    final entry = _historyEntry;
    _historyEntry = null;
    entry?.remove();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final resolvedChildren = _resolveMenuChildren(widget.menuChildren);
    return MenuButtonTheme(
      data: MenuButtonThemeData(
        // Submenu entries must use the same inset as ordinary menu items.
        style: _menuItemStyle.merge(MenuButtonTheme.of(context).style),
      ),
      child: MenuAnchor(
        controller: _effectiveController,
        consumeOutsideTap: true,
        crossAxisUnconstrained: widget.crossAxisUnconstrained,
        animated: widget.animated && !MediaQuery.disableAnimationsOf(context),
        onOpen: _handleOpen,
        onClose: _handleClose,
        style: widget.style,
        menuChildren: resolvedChildren,
        builder: (context, controller, _) => widget.builder(
          context,
          widget.enabled && resolvedChildren.isNotEmpty
              ? () => controller.isOpen ? controller.close() : controller.open()
              : null,
        ),
      ),
    );
  }

  static List<Widget> _resolveMenuChildren(List<Widget> children) {
    if (children.any((child) => child is KazumiMenuItem && child.autofocus)) {
      return children;
    }
    var targetIndex = children.indexWhere(
      (child) =>
          child is KazumiMenuItem &&
          child.selected == true &&
          child.onPressed != null,
    );
    if (targetIndex < 0) {
      targetIndex = children.indexWhere(
        (child) => child is KazumiMenuItem && child.onPressed != null,
      );
    }
    if (targetIndex < 0) return children;
    return [
      for (var i = 0; i < children.length; i++)
        i == targetIndex
            ? (children[i] as KazumiMenuItem).withAutofocus()
            : children[i],
    ];
  }
}

class KazumiMenuItem extends StatelessWidget {
  const KazumiMenuItem({
    super.key,
    required this.label,
    required this.onPressed,
    this.leadingIcon,
    this.selected,
    this.destructive = false,
    this.requestFocusOnHover = true,
    this.autofocus = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final Widget? leadingIcon;

  /// Null for actions; a bool exposes single-choice selection semantics.
  final bool? selected;
  final bool destructive;
  final bool requestFocusOnHover;
  final bool autofocus;

  KazumiMenuItem withAutofocus() => KazumiMenuItem(
        key: key,
        label: label,
        onPressed: onPressed,
        leadingIcon: leadingIcon,
        selected: selected,
        destructive: destructive,
        requestFocusOnHover: requestFocusOnHover,
        autofocus: true,
      );

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final color = destructive
        ? colors.error
        : selected == true
        ? colors.primary
        : null;
    final foregroundColor = color == null
        ? null
        : WidgetStateProperty.resolveWith<Color?>(
            (states) => states.contains(WidgetState.disabled) ? null : color,
          );
    return MenuItemButton(
      autofocus: autofocus,
      onPressed: onPressed,
      requestFocusOnHover: requestFocusOnHover,
      style: ButtonStyle(
        foregroundColor: foregroundColor,
        iconColor: foregroundColor,
      ),
      leadingIcon: leadingIcon,
      child: Semantics(
        selected: selected,
        inMutuallyExclusiveGroup: selected == null ? null : true,
        child: Text(label, textAlign: TextAlign.start),
      ),
    );
  }
}
