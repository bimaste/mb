import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/exchange.dart';
import '../pages/exchange_detail_page.dart';

class ExchangeListItem extends StatelessWidget {
  final Exchange exchange;

  const ExchangeListItem({required this.exchange});

  @override
  Widget build(BuildContext context) {
    final numberFormat = NumberFormat.currency(locale: 'en_US', symbol: '\$');
    final dateFormat = DateFormat('dd/MM/yyyy');

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: CachedNetworkImage(
          imageUrl: 'https://s2.coinmarketcap.com/static/img/exchanges/64x64/${exchange.id}.png',
          placeholder: (context, url) => const CircleAvatar(child: CircularProgressIndicator()),
          errorWidget: (context, url, error) => const CircleAvatar(child: Icon(Icons.error)),
          imageBuilder: (context, imageProvider) => CircleAvatar(
            backgroundImage: imageProvider,
          ),
        ),
        title: Text(exchange.name),
        subtitle: Text('Vol: ${numberFormat.format(exchange.spotVolumeUsd)}'),
        trailing: Text(
          exchange.dateLaunched.isNotEmpty
              ? dateFormat.format(DateTime.parse(exchange.dateLaunched))
              : 'N/A',
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              // A página de detalhes criará seu próprio provider.
              builder: (_) => ExchangeDetailPage(exchangeId: exchange.id),
            ),
          );
        },
      ),
    );
  }
}