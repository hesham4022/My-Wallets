import 'package:first_task/models/wallet_model.dart';
import 'package:first_task/core/services/wallet_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'fetchwallet_state.dart';

class FetchwalletCubit extends Cubit<FetchwalletState> {
  FetchwalletCubit() : super(CardInitialState());

  final WalletRepository _repository = WalletRepository.instance;

  void fetchAllWallets() {
    emit(CardSuccessState(_repository.getWallets()));
  }
}
