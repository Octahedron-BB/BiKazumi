import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Allows D-Pad Up/Down arrows to move focus out of widgets (such as [Slider]
/// or single-line [TextField]) that otherwise consume vertical arrow keys.
class TvVerticalArrowTraversal extends StatefulWidget {
  const TvVerticalArrowTraversal({
    super.key,
    required this.focusNode,
    required this.child,
  });

  final FocusNode focusNode;
  final Widget child;

  @override
  State<TvVerticalArrowTraversal> createState() =>
      _TvVerticalArrowTraversalState();
}

class _TvVerticalArrowTraversalState extends State<TvVerticalArrowTraversal> {
  @override
  void initState() {
    super.initState();
    FocusManager.instance.addEarlyKeyEventHandler(_handleKeyEvent);
  }

  @override
  void dispose() {
    FocusManager.instance.removeEarlyKeyEventHandler(_handleKeyEvent);
    super.dispose();
  }

  KeyEventResult _handleKeyEvent(KeyEvent event) {
    if (!widget.focusNode.hasPrimaryFocus) {
      return KeyEventResult.ignored;
    }
    if (event is KeyDownEvent || event is KeyRepeatEvent) {
      if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
        widget.focusNode.focusInDirection(TraversalDirection.up);
        return KeyEventResult.handled;
      }
      if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
        widget.focusNode.focusInDirection(TraversalDirection.down);
        return KeyEventResult.handled;
      }
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
