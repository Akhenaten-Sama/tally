import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/brand/brand.dart';
import '../../../core/money/money.dart';
import 'bank.dart';

part 'transfer.freezed.dart';

@freezed
abstract class TransferRequest with _$TransferRequest {
  const factory TransferRequest({
    /// Idempotency key, generated once when the user reaches the PIN step.
    /// Retrying with the same reference never sends money twice.
    required String reference,
    required Bank bank,
    required String accountNumber,
    required String accountName,
    required Money amount,
    @Default('') String narration,
  }) = _TransferRequest;
}

@freezed
abstract class Beneficiary with _$Beneficiary {
  const factory Beneficiary({
    required String name,
    required String accountNumber,
    required Bank bank,
    required DateTime lastUsedAt,
  }) = _Beneficiary;
}

/// The bank's own charges, itemised as its SMS alerts and statements show
/// them. Used by brands with [Brand.smsStyleAlerts].
abstract final class BankCharges {
  /// Every transfer alert.
  static const sms = Money(5_00);

  /// Transfers out to another bank, plus 7.5% VAT.
  static const ftCharge = Money(50_00);
  static const vatOnFtCharge = Money(3_75);

  /// Money coming in of ₦10,000 or more.
  static const stampDuty = Money(50_00);
  static const stampDutyFrom = Money(10_000_00);
}

/// What sending money costs, VAT inclusive. Bank-style brands charge the FT
/// charge, VAT and the SMS alert; others pass on the usual NIP tiers.
Money transferFee(Money amount, {required Bank bank}) {
  if (Brand.current.smsStyleAlerts) {
    if (bank.isInternal) return BankCharges.sms;
    return BankCharges.ftCharge + BankCharges.vatOnFtCharge + BankCharges.sms;
  }
  if (bank.isInternal) return const Money.zero();
  if (amount <= const Money(500000)) return const Money(1075);
  if (amount <= const Money(5000000)) return const Money(2688);
  return const Money(5375);
}

/// What receiving money costs: stamp duty on ₦10,000 or more and the SMS
/// alert, for bank-style brands. Free otherwise.
Money incomingTransferCharges(Money amount) {
  if (!Brand.current.smsStyleAlerts) return const Money.zero();
  return amount >= BankCharges.stampDutyFrom
      ? BankCharges.stampDuty + BankCharges.sms
      : BankCharges.sms;
}
