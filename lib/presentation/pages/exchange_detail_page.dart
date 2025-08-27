import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../injection_container.dart' as di;
import '../bloc/exchange_detail_bloc.dart';
import '../bloc/exchange_detail_event.dart';
import '../bloc/exchange_detail_state.dart';

class ExchangeDetailPage extends StatelessWidget {
  final int exchangeId;

  const ExchangeDetailPage({required this.exchangeId});

  @override
  Widget build(BuildContext context) {
    // BlocProvider que obtém uma nova instância do BLoC do service locator
    return BlocProvider(
      create: (_) =>
          di.sl<ExchangeDetailBloc>()..add(FetchExchangeDetails(exchangeId)),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Exchange Details'),
        ),
        body: BlocBuilder<ExchangeDetailBloc, ExchangeDetailState>(
          builder: (context, state) {
            if (state is ExchangeDetailLoading ||
                state is ExchangeDetailInitial) {
              return const Center(
                  child: SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator()));
            } else if (state is ExchangeDetailLoaded) {
              final exchange = state.exchange;
              final numberFormat =
                  NumberFormat.currency(locale: 'en_US', symbol: '\$');
              final percentFormat = NumberFormat.percentPattern();

              return SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: CachedNetworkImage(
                        imageUrl: exchange.logo,
                        placeholder: (context, url) => const CircleAvatar(
                            radius: 40, child: CircularProgressIndicator()),
                        errorWidget: (context, url, error) =>
                            const CircleAvatar(
                                radius: 40, child: Icon(Icons.error)),
                        imageBuilder: (context, imageProvider) => CircleAvatar(
                          backgroundImage: imageProvider,
                          radius: 40,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: Text(exchange.name,
                          style: Theme.of(context).textTheme.headlineSmall),
                    ),
                    const SizedBox(height: 24),
                    Text(exchange.description ?? 'No description available.',
                        textAlign: TextAlign.justify),
                    const SizedBox(height: 16),
                    ListTile(
                        title: const Text('Website'),
                        subtitle: Text(exchange.website ?? 'N/A')),
                    ListTile(
                        title: const Text('Maker Fee'),
                        subtitle:
                            Text(percentFormat.format(exchange.makerFee ?? 0))),
                    ListTile(
                        title: const Text('Taker Fee'),
                        subtitle:
                            Text(percentFormat.format(exchange.takerFee ?? 0))),
                    ListTile(
                      title: const Text('ID'),
                      subtitle: Text(exchange.id.toString()),
                    ),
                    ListTile(
                      title: const Text('Data de Lançamento'),
                      subtitle: Text(exchange.dateLaunched.isNotEmpty
                          ? DateFormat('dd/MM/yyyy')
                              .format(DateTime.parse(exchange.dateLaunched))
                          : 'N/A'),
                    ),
                    const Divider(height: 32),
                    Text('Currencies',
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 8),
                    //Implementação futura para mostrar a lista de exchanges.
                    //Exemplificativo, caso tenha uma APIKey paga/válida.
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.currencies.length,
                      itemBuilder: (context, index) {
                        final currency = state.currencies[index];
                        return ListTile(
                          title: Text(currency.name),
                          trailing:
                              Text(numberFormat.format(currency.priceUsd)),
                        );
                      },
                    ),
                  ],
                ),
              );
            } else if (state is ExchangeDetailError) {
              return Center(
                  child: Text('Error: ${state.message}',
                      style: const TextStyle(color: Colors.red)));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
