import 'package:flutter/material.dart';
import '../../../../shared/widgets/premium_glass_surface.dart';
import '../../domain/adaptive_dock_destination.dart';
import '../../domain/adaptive_dock_mode.dart';
import 'active_destination_lens.dart';
import 'composer_dock_content.dart';
import 'navigation_dock_content.dart';
import 'voice_recording_content.dart';

class PandlyAdaptiveDock extends StatefulWidget {
  const PandlyAdaptiveDock({
    required this.mode,
    required this.currentIndex,
    required this.destinations,
    required this.onDestinationSelected,
    super.key,
    this.textController,
    this.focusNode,
    this.placeholder = 'Escribe un mensaje…',
    this.onSend,
    this.onAttachmentPressed,
    this.onVoiceStart,
    this.onVoiceCancel,
    this.onVoiceComplete,
    this.onComposerClosed,
    this.sendState = ComposerSubmissionState.idle,
    this.enabled = true,
  });

  final AdaptiveDockMode mode;
  final int currentIndex;
  final List<AdaptiveDockDestination> destinations;
  final ValueChanged<int> onDestinationSelected;

  final TextEditingController? textController;
  final FocusNode? focusNode;
  final String placeholder;

  final Future<void> Function(String message)? onSend;
  final VoidCallback? onAttachmentPressed;
  final VoidCallback? onVoiceStart;
  final VoidCallback? onVoiceCancel;
  final ValueChanged<Duration>? onVoiceComplete;
  final VoidCallback? onComposerClosed;

  final ComposerSubmissionState sendState;
  final bool enabled;

  @override
  State<PandlyAdaptiveDock> createState() => _PandlyAdaptiveDockState();
}

class _PandlyAdaptiveDockState extends State<PandlyAdaptiveDock> {
  late TextEditingController _textController;
  late FocusNode _focusNode;
  bool _ownsTextController = false;
  bool _ownsFocusNode = false;

  bool get _isComposerActive =>
      widget.mode == AdaptiveDockMode.composerIdle ||
      widget.mode == AdaptiveDockMode.composerTyping ||
      widget.mode == AdaptiveDockMode.composerMultiline ||
      widget.mode == AdaptiveDockMode.voiceReady ||
      widget.mode == AdaptiveDockMode.voiceRecording ||
      widget.mode == AdaptiveDockMode.sending ||
      widget.mode == AdaptiveDockMode.sendSuccess ||
      widget.mode == AdaptiveDockMode.sendError ||
      widget.mode == AdaptiveDockMode.transitioningToComposer;

  @override
  void initState() {
    super.initState();
    if (widget.textController != null) {
      _textController = widget.textController!;
    } else {
      _textController = TextEditingController();
      _ownsTextController = true;
    }
    if (widget.focusNode != null) {
      _focusNode = widget.focusNode!;
    } else {
      _focusNode = FocusNode();
      _ownsFocusNode = true;
    }
  }

  @override
  void didUpdateWidget(covariant PandlyAdaptiveDock oldWidget) {
    super.didUpdateWidget(oldWidget);
    final injectedController = widget.textController;
    if (injectedController != null && injectedController != _textController) {
      if (_ownsTextController) {
        _textController.dispose();
        _ownsTextController = false;
      }
      _textController = injectedController;
    }
    final injectedFocusNode = widget.focusNode;
    if (injectedFocusNode != null && injectedFocusNode != _focusNode) {
      if (_ownsFocusNode) {
        _focusNode.dispose();
        _ownsFocusNode = false;
      }
      _focusNode = injectedFocusNode;
    }
  }

  @override
  void dispose() {
    if (_ownsTextController) _textController.dispose();
    if (_ownsFocusNode) _focusNode.dispose();
    super.dispose();
  }

  double _getDockHeight() {
    if (widget.mode == AdaptiveDockMode.voiceRecording) {
      return 68.0;
    }
    if (widget.mode == AdaptiveDockMode.composerMultiline) {
      return 100.0;
    }
    return 64.0;
  }

  double _getDockRadius() {
    if (widget.mode == AdaptiveDockMode.composerMultiline) {
      return 31.0;
    }
    return 27.0;
  }

  @override
  Widget build(BuildContext context) {
    // Narrow inherited dependencies: subscribing to slices instead of the whole
    // MediaQuery object avoids rebuilding during unrelated changes (e.g. text scale)
    // while still animating correctly with IME insets.
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
    final screenWidth = MediaQuery.sizeOf(context).width;

    final bottomPosition = keyboardInset > 0
        ? keyboardInset + 8.0
        : (bottomInset > 0 ? bottomInset + 4.0 : 12.0);

    final targetHeight = _getDockHeight();
    final targetRadius = _getDockRadius();

    return Positioned(
      left: 16,
      right: 16,
      bottom: bottomPosition,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minWidth: 320,
            maxWidth: 420,
          ),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 340),
            curve: const Cubic(0.22, 1.0, 0.36, 1.0),
            height: targetHeight +
                (widget.currentIndex == 2 && !_isComposerActive ? 8 : 0),
            child: Stack(
              alignment: Alignment.bottomCenter,
              clipBehavior: Clip.none,
              children: [
                // Main Liquid Glass Outer Shell
                AnimatedContainer(
                  duration: const Duration(milliseconds: 340),
                  curve: const Cubic(0.22, 1.0, 0.36, 1.0),
                  height: targetHeight,
                  child: PremiumGlassSurface(
                    level: GlassLevel.elevated,
                    borderRadius: targetRadius,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                    borderOpacity: _isComposerActive ? 0.30 : 0.22,
                    highlightOpacity: _isComposerActive ? 0.24 : 0.18,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 220),
                      switchInCurve: Curves.easeOut,
                      switchOutCurve: Curves.easeIn,
                      child: widget.mode == AdaptiveDockMode.voiceRecording
                          ? VoiceRecordingContent(
                              key: const ValueKey('voice_recording'),
                              duration: Duration.zero,
                              onCancel: widget.onVoiceCancel,
                            )
                          : _isComposerActive
                              ? ComposerDockContent(
                                  key: const ValueKey('composer_content'),
                                  controller: _textController,
                                  focusNode: _focusNode,
                                  placeholder: widget.placeholder,
                                  submissionState: widget.sendState,
                                  onSend: () {
                                    final text = _textController.text.trim();
                                    if (text.isNotEmpty &&
                                        widget.onSend != null) {
                                      widget.onSend!(text);
                                    }
                                  },
                                  onAttachmentPressed:
                                      widget.onAttachmentPressed,
                                  onVoiceLongPress: widget.onVoiceStart,
                                  onSubmitted: (value) {
                                    if (value.trim().isNotEmpty &&
                                        widget.onSend != null) {
                                      widget.onSend!(value.trim());
                                    }
                                  },
                                )
                              : NavigationDockContent(
                                  key: const ValueKey('nav_content'),
                                  destinations: widget.destinations,
                                  selectedIndex: widget.currentIndex,
                                  onDestinationSelected:
                                      widget.onDestinationSelected,
                                ),
                    ),
                  ),
                ),

                // Active Protruding Circular Glass Lens (Navigation Mode Only)
                if (!_isComposerActive && widget.destinations.isNotEmpty)
                  ActiveDestinationLens(
                    selectedIndex: widget.currentIndex,
                    screenWidth: screenWidth,
                    destinations: widget.destinations,
                    isComposerMode: _isComposerActive,
                    onTap: () =>
                        widget.onDestinationSelected(widget.currentIndex),
                    onDestinationSelected: widget.onDestinationSelected,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
