import 'package:flutter/material.dart';
import 'package:kalium_wallet_flutter/model/setting_item.dart';

// Stored by index: 1 was bananolooker (dead)
enum AvailableBlockExplorerEnum { CREEPER, NANEXPLORER }

class AvailableBlockExplorer extends SettingSelectionItem {
  static const AvailableBlockExplorerEnum defaultExplorer =
      AvailableBlockExplorerEnum.CREEPER;

  AvailableBlockExplorerEnum explorer;

  AvailableBlockExplorer(this.explorer);

  factory AvailableBlockExplorer.fromIndex(int? index) {
    if (index == null ||
        index < 0 ||
        index >= AvailableBlockExplorerEnum.values.length) {
      return AvailableBlockExplorer(defaultExplorer);
    }
    return AvailableBlockExplorer(AvailableBlockExplorerEnum.values[index]);
  }

  String getDisplayName(BuildContext context) {
    switch (explorer) {
      case AvailableBlockExplorerEnum.CREEPER:
        return "creeper.banano.cc";
      case AvailableBlockExplorerEnum.NANEXPLORER:
        return "nanexplorer.com";
    }
  }

  String getBlockUrl(String hash) {
    switch (explorer) {
      case AvailableBlockExplorerEnum.CREEPER:
        return "https://creeper.banano.cc/hash/$hash";
      case AvailableBlockExplorerEnum.NANEXPLORER:
        return "https://nanexplorer.com/banano/block/$hash";
    }
  }

  String getAccountUrl(String account) {
    switch (explorer) {
      case AvailableBlockExplorerEnum.CREEPER:
        return "https://creeper.banano.cc/account/$account";
      case AvailableBlockExplorerEnum.NANEXPLORER:
        return "https://nanexplorer.com/banano/account/$account";
    }
  }

  int getIndex() {
    return explorer.index;
  }
}
