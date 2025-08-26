import '../../domain/entities/exchange.dart';

class ExchangeModel extends Exchange {
  const ExchangeModel({
    required int id,
    required String name,
    required String logo,
    required double spotVolumeUsd,
    required String dateLaunched,
    String? description,
    String? website,
    double? makerFee,
    double? takerFee,
  }) : super(
    id: id,
    name: name,
    logo: logo,
    spotVolumeUsd: spotVolumeUsd,
    dateLaunched: dateLaunched,
    description: description,
    website: website,
    makerFee: makerFee,
    takerFee: takerFee,
  );

  factory ExchangeModel.fromJson(Map<String, dynamic> json) {
    return ExchangeModel(
      id: json['id'],
      name: json['name'],
      logo: json['logo'] ?? '',
      spotVolumeUsd: (json['spot_volume_usd'] as num?)?.toDouble() ?? 0.0,
      dateLaunched: json['date_launched'] ?? '',
      description: json['description'],
      website: json['website'],
      makerFee: (json['maker_fee'] as num?)?.toDouble(),
      takerFee: (json['taker_fee'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'logo': logo,
      'spot_volume_usd': spotVolumeUsd,
      'date_launched': dateLaunched,
      'description': description,
      'website': website,
      'maker_fee': makerFee,
      'taker_fee': takerFee,
    };
  }
}