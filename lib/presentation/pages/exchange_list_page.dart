import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/exchange_list_bloc.dart';
import '../bloc/exchange_list_event.dart';
import '../bloc/exchange_list_state.dart';
import '../widgets/exchange_list_item.dart';

class ExchangeListPage extends StatelessWidget {
  const ExchangeListPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exchanges'),
      ),
      body: BlocBuilder<ExchangeListBloc, ExchangeListState>(
        builder: (context, state) {
          if (state is ExchangeListInitial) {
            // Dispara o evento para buscar os dados
            BlocProvider.of<ExchangeListBloc>(context).add(FetchExchanges());
            return const Center(
                child: SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(),
            ));
          } else if (state is ExchangeListLoading) {
            return const Center(
                child: SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(),
            ));
          } else if (state is ExchangeListLoaded) {
            return ListView.builder(
              itemCount: state.exchanges.length,
              itemBuilder: (context, index) {
                return ExchangeListItem(exchange: state.exchanges[index]);
              },
            );
          } else if (state is ExchangeListError) {
            return Center(
              child: Text(
                'Failed to load exchanges: ${state.message}',
                style: const TextStyle(color: Colors.red),
              ),
            );
          }
          return const Center(child: Text('Something went wrong.'));
        },
      ),
    );
  }
}
