import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:the_luxury_flash_drop/utils/app_colors.dart';
import 'package:the_luxury_flash_drop/utils/app_string.dart';
import 'package:the_luxury_flash_drop/utils/sizeutils.dart';
import '../bloc/pdp_bloc.dart';
import '../bloc/pdp_state.dart';
import '../widgets/hold_button.dart';
import '../widgets/price_chart.dart';

class PdpPage extends StatelessWidget {
  const PdpPage({super.key});

  @override
  Widget build(BuildContext context) {
    SizeUtils().init(context);
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        title: Text(
          AppString.daytonaPandaText,
          style: TextStyle(
            fontSize: SizeUtils.fSize_20(),
            fontWeight: FontWeight.w600,
            letterSpacing: -0.5,
          ),
        ),
      ),
      body: BlocBuilder<PdpBloc, PdpState>(
        builder: (context, state) {
          if (state is PdpInitial || state is PdpLoading) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(
                    color: AppColors.blackColor,
                  ),
                  SizedBox(
                    height: SizeUtils.horizontalBlockSize * 1,
                  ),
                  const Text(
                    AppString.loadingContentText,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      letterSpacing: 1.1,
                    ),
                  ),
                ],
              ),
            );
          }

          if (state is PdpError) {
            return Center(child: Text(state.message));
          }

          if (state is PdpLoaded) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                priceSectionWidget(state),
                LuxuryLineChart(
                  data: state.history,
                  currentPrice: state.currentPrice.price,
                ),
                inventoryWidget(state),
                SizedBox(
                  height: SizeUtils.horizontalBlockSize * 10,
                ),

                Center(
                  child: HoldButton(
                    onComplete: () {
                      openSuccessDialog(context);
                    },
                  ),
                ),
                SizedBox(
                  height: SizeUtils.horizontalBlockSize * 10,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeUtils.horizontalBlockSize * 5,
                  ),
                  child: Text(
                    AppString.descriptionText,
                    style: TextStyle(
                      fontSize: SizeUtils.fSize_12(),
                      fontWeight: FontWeight.bold,
                      color: AppColors.greyTextColor,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeUtils.horizontalBlockSize * 5,
                    vertical: SizeUtils.horizontalBlockSize * 1,
                  ),
                  child: Text(
                    AppString.theRolexDaytonaDescriptionText,
                    style: TextStyle(
                      fontSize: SizeUtils.fSize_15(),
                      color: AppColors.blackColor.withValues(alpha: 0.8),
                      height: 1.3,
                    ),
                  ),
                ),

              ],
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  void openSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Icon(
          Icons.check_circle,
          color: Colors.green,
          size: 60,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppString.allocatedText,
              style: TextStyle(
                fontSize: SizeUtils.fSize_24(),
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(
              height: SizeUtils.horizontalBlockSize * 2,
            ),
            const Text(
              AppString.allocatedSubText,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.greyTextColor,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              AppString.doneText,
              style: TextStyle(
                color: AppColors.blackColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget headerWidget() {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: SizeUtils.horizontalBlockSize * 5,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: SizeUtils.horizontalBlockSize * 0.5,
          ),
        ],
      ),
    );
  }

  Widget priceSectionWidget(PdpLoaded state) {
    return SizedBox(
      width: SizeUtils.horizontalBlockSize * 100,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: SizeUtils.horizontalBlockSize * 5,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              AppString.currentDropPriceText,
              style: TextStyle(
                fontSize: SizeUtils.fSize_12(),
                fontWeight: FontWeight.w700,
                color: AppColors.greyTextColor.withValues(alpha: 0.6),
              ),
            ),
            SizedBox(
              height: SizeUtils.horizontalBlockSize * 1,
            ),
            TweenAnimationBuilder<double>(
              tween: Tween<double>(
                end: state.currentPrice.price,
              ),
              duration: const Duration(
                milliseconds: 600,
              ),
              curve: Curves.easeOutExpo,
              builder: (context, value, child) {
                return Text(
                  NumberFormat.currency(symbol: '\$').format(value),
                  style: TextStyle(fontSize: SizeUtils.fSize_30(), fontWeight: FontWeight.w800, fontFeatures: const [FontFeature.tabularFigures()], letterSpacing: -1, color: AppColors.blackColor),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget inventoryWidget(PdpLoaded state) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: SizeUtils.horizontalBlockSize * 5,
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: SizeUtils.horizontalBlockSize * 3,
              vertical: SizeUtils.horizontalBlockSize * 1.5,
            ),
            decoration: BoxDecoration(
              color: AppColors.redColor.withValues(
                alpha: 0.1,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.flash_on,
                  color: AppColors.redColor,
                  size: 16,
                ),
                SizedBox(
                  width: SizeUtils.horizontalBlockSize,
                ),
                Text(
                  '${state.currentPrice.inventory} ${AppString.liveDemandText}',
                  style: TextStyle(
                    color: AppColors.redColor,
                    fontWeight: FontWeight.w700,
                    fontSize: SizeUtils.fSize_12(),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: SizeUtils.horizontalBlockSize * 3,
          ),
          Text(
            AppString.highText,
            style: TextStyle(
              color: AppColors.greyTextColor,
              fontSize: SizeUtils.fSize_14(),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
