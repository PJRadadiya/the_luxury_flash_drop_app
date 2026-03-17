import 'package:equatable/equatable.dart';
import '../../domain/entities/product_price.dart';

abstract class PdpState extends Equatable {
  const PdpState();

  @override
  List<Object?> get props => [];
}

class PdpInitial extends PdpState {}

class PdpLoading extends PdpState {}

class PdpLoaded extends PdpState {
  final List<ProductPrice> history;
  final ProductPrice currentPrice;

  const PdpLoaded({
    required this.history,
    required this.currentPrice,
  });

  PdpLoaded copyWith({
    List<ProductPrice>? historicalData,
    ProductPrice? currentPrice,
  }) {
    return PdpLoaded(
      history: historicalData ?? this.history,
      currentPrice: currentPrice ?? this.currentPrice,
    );
  }

  @override
  List<Object?> get props => [history, currentPrice];
}

class PdpError extends PdpState {
  final String message;
  const PdpError(this.message);

  @override
  List<Object?> get props => [message];
}
