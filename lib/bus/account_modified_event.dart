import 'package:event_taxi/event_taxi.dart';
import 'package:kalium_wallet_flutter/model/db/account.dart';

class AccountModifiedEvent implements Event {
  final Account account;
  final bool deleted;

  AccountModifiedEvent({required this.account, this.deleted = false});
}