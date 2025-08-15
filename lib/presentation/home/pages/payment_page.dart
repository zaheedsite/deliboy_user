import 'package:flutter/material.dart';
import 'package:deliboy_user/data/models/response/order_response_model.dart';

import '../../../core/core.dart';
import '../models/bank_account_model.dart';
import '../widgets/payment_method.dart';

class PaymentPage extends StatefulWidget {
  final OrderResponseModel order;
  const PaymentPage({super.key, required this.order});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  final selectedPayment = ValueNotifier<String>('ID_DANA');
  final selectedPaymentBottomSheet = ValueNotifier<String>('ID_DANA');

  final banks = [
    BankAccountModel(
      code: 'ID_OVO',
      name: 'OVO',
      image: Assets.images.payments.ovo.path,
    ),
    BankAccountModel(
      code: 'ID_DANA',
      name: 'DANA',
      image: Assets.images.payments.dana.path,
    ),
    BankAccountModel(
      code: 'ID_LINKAJA',
      name: 'LinkAja',
      image: Assets.images.payments.linkAja.path,
    ),
    BankAccountModel(
      code: 'ID_SHOPEEPAY',
      name: 'Shopee Pay',
      image: Assets.images.payments.shopeePay.path,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final totalBelanja = widget.order.data?.totalPrice ?? 0;
    final biayaPengiriman = widget.order.data?.shippingCost ?? 0;
    final totalTagihan = widget.order.data?.totalBill ?? 0;

    List<BankAccountModel> banksLimit = [banks[0], banks[1]];

    void seeAllTap() {
      showModalBottomSheet(
        context: context,
        useSafeArea: true,
        isScrollControlled: true,
        backgroundColor: AppColors.white,
        builder: (BuildContext context) {
          selectedPaymentBottomSheet.value = selectedPayment.value;
          BankAccountModel? bankSelected;

          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 14.0,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(40.0)),
                  child: ColoredBox(
                    color: AppColors.background,
                    child: SizedBox(height: 8.0, width: 55.0),
                  ),
                ),
                const SpaceHeight(20.0),
                const Text(
                  'Metode Pembayaran',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SpaceHeight(16.0),
                ValueListenableBuilder(
                  valueListenable: selectedPaymentBottomSheet,
                  builder:
                      (context, value, _) => ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder:
                            (context, index) => PaymentMethod(
                              isActive: value == banks[index].code,
                              data: banks[index],
                              onTap: () {
                                selectedPaymentBottomSheet.value =
                                    banks[index].code;
                                bankSelected = banks[index];
                              },
                            ),
                        separatorBuilder: (_, __) => const SpaceHeight(14.0),
                        itemCount: banks.length,
                      ),
                ),
                const SpaceHeight(34.0),
                Button.filled(
                  onPressed: () {
                    if (bankSelected != null) {
                      selectedPayment.value = bankSelected!.code;
                      if (banksLimit.first != bankSelected!) {
                        banksLimit[1] = bankSelected!;
                      }
                    }
                    selectedPaymentBottomSheet.value = bankSelected!.code;
                    context.pop();
                  },
                  label: 'Konfirmasi',
                ),
              ],
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: ListView(
        padding: const EdgeInsets.all(20.0),
        children: [
          Row(
            children: [
              const Text(
                'Pilih Metode Pembayaran',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              const Spacer(),
              InkWell(
                onTap: seeAllTap,
                child: const Text(
                  'Lihat semua',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SpaceHeight(14.0),
          ValueListenableBuilder(
            valueListenable: selectedPayment,
            builder:
                (context, value, _) => ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder:
                      (context, index) => PaymentMethod(
                        isActive: value == banksLimit[index].code,
                        data: banksLimit[index],
                        onTap:
                            () =>
                                selectedPayment.value = banksLimit[index].code,
                      ),
                  separatorBuilder: (_, __) => const SpaceHeight(14.0),
                  itemCount: banksLimit.length,
                ),
          ),
          const SpaceHeight(50.0),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 16.0,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.0),
              border: Border.all(color: AppColors.stroke),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Ringkasan Pembayaran',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SpaceHeight(16.0),
                Row(
                  children: [
                    const Text(
                      'Total Belanja',
                      style: TextStyle(color: AppColors.gray3),
                    ),
                    const Spacer(),
                    Text(
                      totalBelanja.currencyFormatRp,
                      style: const TextStyle(color: AppColors.gray3),
                    ),
                  ],
                ),
                const SpaceHeight(8.0),
                Row(
                  children: [
                    const Text(
                      'Biaya Pengiriman',
                      style: TextStyle(color: AppColors.gray3),
                    ),
                    const Spacer(),
                    Text(
                      biayaPengiriman.currencyFormatRp,
                      style: const TextStyle(color: AppColors.gray3),
                    ),
                  ],
                ),
                const SpaceHeight(16.0),
                const DottedDivider(color: AppColors.gray1, dashWidth: 4),
                const SpaceHeight(16.0),
                Row(
                  children: [
                    const Text(
                      'Total Tagihan',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const Spacer(),
                    Text(
                      totalTagihan.currencyFormatRp,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ValueListenableBuilder(
          valueListenable: selectedPayment,
          builder:
              (context, value, _) => Button.filled(
                disabled: value.isEmpty,
                onPressed: () async {
                  context.showDialogSuccess(
                    'Pembayaran Berhasil',
                    'Pesanan kamu akan segera ditinjau dan diproses oleh kami ya, tunggu notifikasi selanjutnya.',
                  );
                  await Future.delayed(const Duration(seconds: 2));
                  if (context.mounted) context.popToRoot();
                },
                label: 'Bayar Sekarang',
              ),
        ),
      ),
    );
  }
}
