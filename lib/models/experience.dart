import 'package:json_annotation/json_annotation.dart';

part 'experience.g.dart';

/// Portfolio experience synchronized with the Django REST Framework API.
@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  const Experience({
    required this.title,
    required this.description,
    required this.startedAt,
    this.category = 'full-time',
    this.thumbnail,
    this.endedAt,
    this.isOngoing = false,
    this.id,
  });

  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;

  final String title;
  final String description;

  @JsonKey(defaultValue: 'full-time')
  final String category;

  @JsonKey(includeIfNull: false)
  final String? thumbnail;

  final DateTime startedAt;
  final DateTime? endedAt;

  @JsonKey(defaultValue: false, includeToJson: false)
  final bool isOngoing;

  String get categoryLabel {
    switch (category) {
      case 'internship':
        return 'Internship';
      case 'research':
        return 'Research';
      case 'volunteer':
        return 'Volunteer';
      case 'part-time':
        return 'Part-Time';
      case 'freelance':
        return 'Freelance';
      case 'full-time':
      default:
        return 'Full-Time';
    }
  }

  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
}
