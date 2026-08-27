import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../domain/adaptive_dock_mode.dart';

class AdaptiveDockController extends ChangeNotifier {
  AdaptiveDockController({
    AdaptiveDockMode initialMode = AdaptiveDockMode.navigation,
    int initialIndex = 0,
    TextEditingController? externalTextController,
    FocusNode? externalFocusNode,
  })  : _mode = initialMode,
        _selectedIndex = ValueNotifier<int>(initialIndex),
        _textController = externalTextController ?? TextEditingController(),
        _focusNode = externalFocusNode ?? FocusNode(),
        _ownsTextController = externalTextController == null,
        _ownsFocusNode = externalFocusNode == null {
    _textController.addListener(_onTextChanged);
    _focusNode.addListener(_onFocusChanged);
  }

  AdaptiveDockMode _mode;

  /// Single source of navigation truth.
  ///
  /// Exposed as [ValueListenable<int>] so the primary destination surface
  /// (IndexedStack body) can rebuild on selection changes ONLY, without
  /// re-emitting on composer typing/focus notifications (OPT-002 scoping).
  /// The dock consumes [ChangeNotifier] notifications; both read the same
  /// stored value — there is no second selected-index field anywhere.
  final ValueNotifier<int> _selectedIndex;
  final TextEditingController _textController;
  final FocusNode _focusNode;
  final bool _ownsTextController;
  final bool _ownsFocusNode;

  ComposerSubmissionState _submissionState = ComposerSubmissionState.idle;
  String _draftText = '';
  Duration _recordingDuration = Duration.zero;
  int _composerGeneration = 0;

  AdaptiveDockMode get mode => _mode;
  int get selectedIndex => _selectedIndex.value;
  ValueListenable<int> get selectedIndexListenable => _selectedIndex;
  TextEditingController get textController => _textController;
  FocusNode get focusNode => _focusNode;
  ComposerSubmissionState get submissionState => _submissionState;
  String get draftText => _draftText;
  Duration get recordingDuration => _recordingDuration;

  bool get isComposerActive =>
      _mode == AdaptiveDockMode.composerIdle ||
      _mode == AdaptiveDockMode.composerTyping ||
      _mode == AdaptiveDockMode.composerMultiline ||
      _mode == AdaptiveDockMode.voiceReady ||
      _mode == AdaptiveDockMode.voiceRecording ||
      _mode == AdaptiveDockMode.sending ||
      _mode == AdaptiveDockMode.sendSuccess ||
      _mode == AdaptiveDockMode.sendError ||
      _mode == AdaptiveDockMode.transitioningToComposer;

  final Set<int> _prefetchedIndices = <int>{0};
  Set<int> get prefetchedIndices => Set.unmodifiable(_prefetchedIndices);

  void selectDestination(int index) {
    if (_selectedIndex.value == index && !isComposerActive) return;
    _selectedIndex.value = index;
    _prefetchedIndices.add(index);
    notifyListeners();
  }

  /// Guillermo Rauch Optimistic UI: Pre-renders target screen in background on hover/drag
  void prefetchDestination(int index) {
    if (index < 0 || index > 4) return;
    if (_prefetchedIndices.contains(index)) return;

    _prefetchedIndices.add(index);
    // Background warm-up trigger for zero-latency screen presentation
    notifyListeners();
  }

  void openComposer({String? initialText}) {
    final generation = ++_composerGeneration;
    if (initialText != null && initialText.isNotEmpty) {
      _textController.text = initialText;
    } else if (_draftText.isNotEmpty) {
      _textController.text = _draftText;
    }
    _mode = AdaptiveDockMode.transitioningToComposer;
    notifyListeners();

    Future.delayed(const Duration(milliseconds: 100), () {
      if (generation != _composerGeneration) return;
      if (!_focusNode.hasFocus) {
        _focusNode.requestFocus();
      }
      _mode = _textController.text.isEmpty
          ? AdaptiveDockMode.composerIdle
          : AdaptiveDockMode.composerTyping;
      notifyListeners();
    });
  }

  void closeComposer({bool saveDraft = true}) {
    final generation = ++_composerGeneration;
    if (saveDraft) {
      _draftText = _textController.text;
    }
    _focusNode.unfocus();
    _mode = AdaptiveDockMode.transitioningToNavigation;
    notifyListeners();

    Future.delayed(const Duration(milliseconds: 250), () {
      if (generation != _composerGeneration) return;
      _mode = AdaptiveDockMode.navigation;
      _textController.clear();
      notifyListeners();
    });
  }

  void setSubmissionState(ComposerSubmissionState state) {
    _submissionState = state;
    if (state == ComposerSubmissionState.sending) {
      _mode = AdaptiveDockMode.sending;
    } else if (state == ComposerSubmissionState.success) {
      _mode = AdaptiveDockMode.sendSuccess;
      _textController.clear();
      _draftText = '';
      Future.delayed(const Duration(milliseconds: 300), () {
        _submissionState = ComposerSubmissionState.idle;
        _mode = AdaptiveDockMode.composerIdle;
        notifyListeners();
      });
    } else if (state == ComposerSubmissionState.error) {
      _mode = AdaptiveDockMode.sendError;
    }
    notifyListeners();
  }

  void startVoiceRecording() {
    _mode = AdaptiveDockMode.voiceRecording;
    _recordingDuration = Duration.zero;
    notifyListeners();
  }

  void updateVoiceDuration(Duration duration) {
    _recordingDuration = duration;
    notifyListeners();
  }

  void stopVoiceRecording() {
    _mode = _textController.text.isEmpty
        ? AdaptiveDockMode.composerIdle
        : AdaptiveDockMode.composerTyping;
    notifyListeners();
  }

  void _onTextChanged() {
    final text = _textController.text;
    if (isComposerActive &&
        _mode != AdaptiveDockMode.sending &&
        _mode != AdaptiveDockMode.voiceRecording) {
      if (text.isEmpty) {
        _mode = AdaptiveDockMode.composerIdle;
      } else if (text.contains('\n') || text.length > 35) {
        _mode = AdaptiveDockMode.composerMultiline;
      } else {
        _mode = AdaptiveDockMode.composerTyping;
      }
      notifyListeners();
    }
  }

  void _onFocusChanged() {
    notifyListeners();
  }

  @override
  void dispose() {
    _textController.removeListener(_onTextChanged);
    _focusNode.removeListener(_onFocusChanged);
    _selectedIndex.dispose();
    if (_ownsTextController) {
      _textController.dispose();
    }
    if (_ownsFocusNode) {
      _focusNode.dispose();
    }
    super.dispose();
  }
}
