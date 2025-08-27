import '../../domain/entities/exchange.dart';

class ExchangeModel extends Exchange {
  const ExchangeModel({
    required int id,
    required String name,
    String? description,
    String? website,
    required String logo,
    double? makerFee,
    double? takerFee,
    required double spotVolumeUsd,
    String? dateLaunched,
  }) : super(
          id: id,
          name: name,
          description: description,
          website: website,
          logo: logo,
          makerFee: makerFee,
          takerFee: takerFee,
          spotVolumeUsd: spotVolumeUsd,
          dateLaunched: dateLaunched ?? '',
        );

  factory ExchangeModel.fromJson(Map<String, dynamic> json) {
    return ExchangeModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      website: json['urls']?['website']?.first,
      logo: json['logo'] ?? '',
      makerFee: (json['maker_fee'] as num?)?.toDouble(),
      takerFee: (json['taker_fee'] as num?)?.toDouble(),
      spotVolumeUsd: json['spot_volume_usd'] ?? 0.0,
      dateLaunched: json['date_launched'] as String?,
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
