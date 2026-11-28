// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'representative_node.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RepresentativeNode _$RepresentativeNodeFromJson(Map<String, dynamic> json) =>
    RepresentativeNode(
      address: json['address'] as String,
      alias: json['alias'] as String?,
      online: json['online'] as bool,
      weightPercentage: _toDouble(json['weightPercentage']),
      uptimePercentSemiAnnual: _toDouble(
        _readUptimePercentage(json, 'semiAnnual'),
      ),
      daysAge: _toDouble(json['daysAge']),
      score: _toInt(json['score']),
    );
