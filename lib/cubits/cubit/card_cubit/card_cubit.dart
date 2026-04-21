import 'package:first_task/models/card_model.dart';
import 'package:first_task/core/services/wallet_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'card_state.dart';

class CardCubit extends Cubit<CardState> {
  CardCubit() : super(CardInitialState());

  final WalletRepository _repository = WalletRepository.instance;

  void fetchAllCards() {
    emit(CardSuccessState(_repository.getCards()));
  }
}
