import 'package:flutter/material.dart';

import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/core.dart';
import 'package:deliboy_user/core/constants/variables.dart';
import '../bloc/get_history/get_history_bloc.dart';
import '../models/product_model.dart';
import '../models/order_view_model.dart';
import '../widgets/history_card.dart';
import 'package:deliboy_user/data/datasources/order_remote_datasource.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  late final GetHistoryBloc _bloc;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _bloc = GetHistoryBloc(OrderRemoteDatasource());
    // initial load
    _bloc.add(const GetHistoryEvent.getHistories());
    // poll every 10 seconds to auto-refresh
    _timer = Timer.periodic(const Duration(seconds: 10), (_) {
      _bloc.add(const GetHistoryEvent.getHistories());
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _bloc.close();
    super.dispose();
  }

  Future<void> _refresh() async {
    _bloc.add(const GetHistoryEvent.getHistories());
    // wait a bit to allow fetch to start
    await Future.delayed(const Duration(milliseconds: 500));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: Scaffold(
        appBar: AppBar(title: const Text('History')),
        body: BlocBuilder<GetHistoryBloc, GetHistoryState>(
          builder: (context, state) {
            return state.when(
              initial: () => const SizedBox.shrink(),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (message) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Assets.icons.alert.empty.svg(),
                    const SpaceHeight(20.0),
                    Text(
                      message,
                      style: const TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              loaded: (orders) {
                if (orders.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Assets.icons.alert.empty.svg(),
                        const SpaceHeight(20.0),
                        const Text(
                          'Riwayat pesanan akan  kamu lihat di sini',
                          style: TextStyle(
                            fontSize: 18.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                // map backend OrderHistory -> List<OrderView>
                final mapped = orders.map((order) => OrderView.fromOrderHistory(order)).toList();

                return RefreshIndicator(
                  onRefresh: _refresh,
                  child: ListView.separated(
                    padding: const EdgeInsets.all(20.0),
                    itemCount: mapped.length,
                    separatorBuilder: (context, index) => const SpaceHeight(10.0),
                    itemBuilder: (context, index) => HistoryCard(order: mapped[index]),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
