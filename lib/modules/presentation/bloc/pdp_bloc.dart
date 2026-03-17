import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/product_repository.dart';
import 'pdp_event.dart';
import 'pdp_state.dart';

class PdpBloc extends Bloc<PdpEvent, PdpState> {
  final ProductRepository _repository;
  StreamSubscription? _price;

  PdpBloc(this._repository) : super(PdpInitial()) {
    on<LoadPdpData>(_onLoadPdpData);
    on<UpdatePrice>(_onUpdatePrice);
  }

  Future<void> _onLoadPdpData(LoadPdpData event, Emitter<PdpState> emit) async {
    emit(PdpLoading());
    try {
      final historicalData = await _repository.fetchHistoricalData();
      final initialPrice = historicalData.last;
      
      emit(PdpLoaded(
        history: historicalData,
        currentPrice: initialPrice,
      ));

      _price?.cancel();
      _price = _repository.getPriceStream().listen((newPrice) {
        add(UpdatePrice(newPrice));
      });
    } catch (e) {
      emit(PdpError(e.toString()));
    }
  }

  void _onUpdatePrice(UpdatePrice event, Emitter<PdpState> emit) {
    if (state is PdpLoaded) {
      final currentState = state as PdpLoaded;
      emit(currentState.copyWith(
        currentPrice: event.newPrice,
        historicalData: [...currentState.history, event.newPrice],
      ));
    }
  }

  @override
  Future<void> close() {
    _price?.cancel();
    return super.close();
  }
}
