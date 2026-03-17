import 'package:equatable/equatable.dart';
import '../../domain/entities/product_price.dart';

abstract class PdpEvent extends Equatable {
  const PdpEvent();

  @override
  List<Object?> get props => [];
}

class LoadPdpData extends PdpEvent {}

class UpdatePrice extends PdpEvent {
  final ProductPrice newPrice;
  const UpdatePrice(this.newPrice);

  @override
  List<Object?> get props => [newPrice];
}
