import 'package:flutter/material.dart';
import 'package:the_luxury_flash_drop/utils/app_colors.dart';
import 'package:the_luxury_flash_drop/utils/app_string.dart';
import 'package:the_luxury_flash_drop/utils/sizeutils.dart';

enum ButtonState { idle, pressing, loading, success }

class HoldButton extends StatefulWidget {
  final VoidCallback onComplete;

  const HoldButton({super.key, required this.onComplete});

  @override
  State<HoldButton> createState() => _HoldButtonState();
}

class _HoldButtonState extends State<HoldButton> with TickerProviderStateMixin {
  late AnimationController _progressController;
  late AnimationController _morphController;
  ButtonState _state = ButtonState.idle;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _morphController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _progressController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _startLoading();
      }
    });
  }

  void _startLoading() async {
    setState(() => _state = ButtonState.loading);
    // Simulate inventory verification
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() => _state = ButtonState.success);
      widget.onComplete();
    }
  }

  void _onTapDown(TapDownDetails details) {
    if (_state == ButtonState.idle) {
      setState(() => _state = ButtonState.pressing);
      _progressController.forward();
    }
  }

  void _onTapUp(TapUpDetails details) {
    if (_state == ButtonState.pressing) {
      _progressController.reverse();
      setState(() => _state = ButtonState.idle);
    }
  }

  @override
  void dispose() {
    _progressController.dispose();
    _morphController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: () {
        if (_state == ButtonState.pressing) {
          _progressController.reverse();
          setState(() => _state = ButtonState.idle);
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: SizeUtils.horizontalBlockSize * 20,
        width: SizeUtils.horizontalBlockSize * 20,
        decoration: BoxDecoration(
          color: _state == ButtonState.success ? AppColors.activeColor : AppColors.blackColor,
          borderRadius: BorderRadius.circular(60),
        ),
        alignment: Alignment.center,
        child: _buildContent(),
      ),
    );
  }

  Widget _buildContent() {
    if (_state == ButtonState.loading) {
      return   Padding(
        padding: EdgeInsets.all(SizeUtils.horizontalBlockSize * 3),
        child: const CircularProgressIndicator(
          color: AppColors.whiteColor,
          strokeWidth: 3,
        ),
      );
    }

    if (_state == ButtonState.success) {
      return const Icon(Icons.check, color: AppColors.whiteColor, size: 40);
    }

    return Stack(
      alignment: Alignment.center,
      children: [
        if (_state == ButtonState.pressing)
          SizedBox(
            height: SizeUtils.horizontalBlockSize * 18,
            width: SizeUtils.horizontalBlockSize * 18,
            child: AnimatedBuilder(
              animation: _progressController,
              builder: (context, child) {
                return CircularProgressIndicator(
                  value: _progressController.value,
                  color: AppColors.whiteColor,
                  strokeWidth: 4,
                );
              },
            ),
          ),
        Text(
          _state == ButtonState.pressing ? "" : AppString.holdText,
          style:   TextStyle(
            fontSize: SizeUtils.fSize_18(),
            color: AppColors.whiteColor,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }
}
