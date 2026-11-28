import 'package:event_taxi/event_taxi.dart';
import 'package:kalium_wallet_flutter/model/db/account.dart';

class AccountChangedEvent implements Event {
  final Account account;
  final bool delayPop;
  final bool noPop;

  AccountChangedEvent({required this.account, this.delayPop = false, this.noPop = false});
}