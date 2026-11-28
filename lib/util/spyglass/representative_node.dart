import 'package:json_annotation/json_annotation.dart';

part 'representative_node.g.dart';

double _toDouble(v) {
  return (v as num).toDouble();
}

int _toInt(v) {
  return (v as num).round();
}

Object? _readUptimePercentage(Map json, String period) {
  return (json['uptimePercentages'] as Map?)?[period] ?? 0;
}

/// A representative as scored by the Spyglass API
@JsonSerializable(createToJson: false)
class RepresentativeNode {
  @JsonKey(name: 'address')
  String address;

  @JsonKey(name: 'alias')
  String? alias;

  @JsonKey(name: 'online')
  bool online;

  @JsonKey(name: 'weightPercentage', fromJson: _toDouble)
  double weightPercentage;

  @JsonKey(
      name: 'semiAnnual', readValue: _readUptimePercentage, fromJson: _toDouble)
  double uptimePercentSemiAnnual;

  @JsonKey(name: 'daysAge', fromJson: _toDouble)
  double daysAge;

  @JsonKey(name: 'score', fromJson: _toInt)
  int score;

  RepresentativeNode({
    required this.address,
    this.alias,
    required this.online,
    required this.weightPercentage,
    required this.uptimePercentSemiAnnual,
    required this.daysAge,
    required this.score,
  });

  factory RepresentativeNode.fromJson(Map<String, dynamic> json) =>
      _$RepresentativeNodeFromJson(json);
}
