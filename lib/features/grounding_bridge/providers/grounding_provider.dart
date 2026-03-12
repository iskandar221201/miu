import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:miu/data/models/journal_entry.dart';
import 'package:miu/data/models/mood_type.dart';
import 'package:miu/features/journal/providers/journal_provider.dart';
import 'package:uuid/uuid.dart';

/// Model state sementara untuk grounding session.
class GroundingSessionState {
  final String? feelingText;
  final MoodType? mood;
  final String? factText;
  final List<String> tags;
  final String? truthCheckAnswer;
  final String? reframeText;
  final String? microPoetry;

  const GroundingSessionState({
    this.feelingText,
    this.mood,
    this.factText,
    this.tags = const [],
    this.truthCheckAnswer,
    this.reframeText,
    this.microPoetry,
  });

  factory GroundingSessionState.empty() => const GroundingSessionState();

  GroundingSessionState copyWith({
    String? feelingText,
    MoodType? mood,
    String? factText,
    List<String>? tags,
    String? truthCheckAnswer,
    String? reframeText,
    String? microPoetry,
  }) {
    return GroundingSessionState(
      feelingText: feelingText ?? this.feelingText,
      mood: mood ?? this.mood,
      factText: factText ?? this.factText,
      tags: tags ?? this.tags,
      truthCheckAnswer: truthCheckAnswer ?? this.truthCheckAnswer,
      reframeText: reframeText ?? this.reframeText,
      microPoetry: microPoetry ?? this.microPoetry,
    );
  }
}

/// Notifier untuk mengelola state grounding session.
class GroundingSessionNotifier extends Notifier<GroundingSessionState> {
  @override
  GroundingSessionState build() {
    return GroundingSessionState.empty();
  }

  void setFeeling({required String text, required MoodType mood}) {
    state = state.copyWith(feelingText: text, mood: mood);
  }

  void setFact({required String text, required List<String> tags}) {
    state = state.copyWith(factText: text, tags: tags);
  }

  void setTruthCheck(String answer) {
    state = state.copyWith(truthCheckAnswer: answer);
  }

  void setReframe(String text) {
    state = state.copyWith(reframeText: text);
  }

  void setMicroPoetry(String text) {
    state = state.copyWith(microPoetry: text);
  }

  Future<void> saveAndComplete() async {
    final repo = ref.read(journalRepositoryProvider);
    final entry = JournalEntry.create(
      id: const Uuid().v4(),
      createdAt: DateTime.now(),
      feelingText: state.feelingText ?? '',
      factText: state.factText ?? '',
      reframeText: state.reframeText,
      mood: state.mood ?? MoodType.calm,
      tags: state.tags,
      truthCheckAnswer: state.truthCheckAnswer,
      microPoetry: state.microPoetry,
      isComplete: true,
    );
    await repo.saveEntry(entry);
    // Invalidate journal list agar refresh.
    ref.invalidate(journalListProvider);
  }

  void reset() {
    state = GroundingSessionState.empty();
  }
}

/// Provider untuk grounding session.
final groundingSessionProvider =
    NotifierProvider<GroundingSessionNotifier, GroundingSessionState>(() {
      return GroundingSessionNotifier();
    });
