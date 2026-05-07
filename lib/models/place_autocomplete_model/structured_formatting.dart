import 'main_text_matched_substring.dart';

class StructuredFormatting {
  String? mainText;
  List<MainTextMatchedSubstring>? mainTextMatchedSubstrings;
  String? secondaryText;

  StructuredFormatting({
    this.mainText,
    this.mainTextMatchedSubstrings,
    this.secondaryText,
  });

  factory StructuredFormatting.fromJson(Map<String, dynamic> json) {
    return StructuredFormatting(
      mainText: json['main_text'] as String?,
      mainTextMatchedSubstrings:
          (json['main_text_matched_substrings'] as List<dynamic>?)
              ?.map(
                (e) => MainTextMatchedSubstring.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList(),
      // اسم الاوبجكت العاوزه : نجيب القيمة من الـجسون وبنحددله انها هتكون list<dynamic علشان مش عارف القيم > وهعمل ماب عليا الف علي كل عنصر واعمل اجراء معين
      secondaryText: json['secondary_text'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'main_text': mainText,
    'main_text_matched_substrings': mainTextMatchedSubstrings
        ?.map((e) => e.toJson())
        .toList(),
    'secondary_text': secondaryText,
  };
}
