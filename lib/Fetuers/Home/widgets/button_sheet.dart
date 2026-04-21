import 'package:first_task/Fetuers/Home/widgets/add_card_form.dart';
import 'package:flutter/material.dart';

class AddBottomsheet extends StatelessWidget {
  const AddBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: AddCardForm(),
    );
  }
}
