import 'package:flutter/widgets.dart';
import 'package:miu/core/extensions/context_ext.dart';
import 'package:miu/features/daily_kind_words/models/kind_word_category.dart';

/// Konten default kind words.
List<({String id, KindWordCategory category, String text})> getDefaultKindWords(
  BuildContext context,
) {
  final l10n = context.l10n;
  return [
    // ✨ VALIDASI & KETENANGAN
    (
      id: 'default_v_01',
      category: KindWordCategory.validation,
      text: l10n.kw_v_01,
    ),
    (
      id: 'default_v_02',
      category: KindWordCategory.validation,
      text: l10n.kw_v_02,
    ),
    (
      id: 'default_v_03',
      category: KindWordCategory.validation,
      text: l10n.kw_v_03,
    ),
    (
      id: 'default_v_04',
      category: KindWordCategory.validation,
      text: l10n.kw_v_04,
    ),
    (
      id: 'default_v_05',
      category: KindWordCategory.validation,
      text: l10n.kw_v_05,
    ),

    // ⚓ GROUNDING (REALITA)
    (
      id: 'default_g_01',
      category: KindWordCategory.grounding,
      text: l10n.kw_g_01,
    ),
    (
      id: 'default_g_02',
      category: KindWordCategory.grounding,
      text: l10n.kw_g_02,
    ),
    (
      id: 'default_g_03',
      category: KindWordCategory.grounding,
      text: l10n.kw_g_03,
    ),
    (
      id: 'default_g_04',
      category: KindWordCategory.grounding,
      text: l10n.kw_g_04,
    ),
    (
      id: 'default_g_05',
      category: KindWordCategory.grounding,
      text: l10n.kw_g_05,
    ),

    // 🐱 SAPAAN HANGAT
    (id: 'default_w_01', category: KindWordCategory.warmth, text: l10n.kw_w_01),
    (id: 'default_w_02', category: KindWordCategory.warmth, text: l10n.kw_w_02),
    (id: 'default_w_03', category: KindWordCategory.warmth, text: l10n.kw_w_03),
    (id: 'default_w_04', category: KindWordCategory.warmth, text: l10n.kw_w_04),
    (id: 'default_w_05', category: KindWordCategory.warmth, text: l10n.kw_w_05),
  ];
}
