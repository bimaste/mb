import 'package:equatable/equatable.dart';

class Exchange extends Equatable {
  final int id;
  final String name;
  final String logo;
  final double spotVolumeUsd;
  final String dateLaunched;
  final String? description;
  final String? website;
  final double? makerFee;
  final double? takerFee;

  const Exchange({
    required this.id,
    required this.name,
    required this.logo,
    required this.spotVolumeUsd,
    required this.dateLaunched,
    this.description,
    this.website,
    this.makerFee,
    this.takerFee,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        logo,
        spotVolumeUsd,
        dateLaunched,
        description,
        website,
        makerFee,
        takerFee,
      ];
}
