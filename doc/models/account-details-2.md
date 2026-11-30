
# Account Details 2

Response data object or list of objects.

## Structure

`AccountDetails2`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `account_id` | `String` | Required | Unique identifier for the account |
| `account_state` | [`AccountStateEnum`](../../doc/models/account-state-enum.md) | Required | Current state of the account:<br><br>* PENDING: user data stored at Shell (after accepting Shell terms → also trigger account linking with GCDM), but account creation flow not finished (e.g. payment setup not completed) → on new webscreens link out, redirect customer directly to pending account creation step<br>* ACTIVE: user creation fully finished, e.g. also payment method added<br>* BLOCKED: user account blocked due to terms updated, pending deletion, payment invalid (CC deleted or expired) |
| `account_state_reason` | [`AccountStateReasonEnum`](../../doc/models/account-state-reason-enum.md) | Optional | Reason for the current account state:<br><br>* UNKNOWN: Used for unknown reasons when account_state is BLOCKED - Maps to status_code 2904<br>* USER_PENDING_DELETION: Oauth2OemUserDetails.pendingDeletion is true - user pending deletion - Maps to status_code 2900<br>* USER_TERMS_NOT_ACCEPTED: User has not accepted terms and conditions - Maps to status_code 2903<br>* PAYMENT_METHOD_NOT_SET_UP: Payment method not configured in payment system - Maps to status_code 2906<br>* PAYMENT_METHOD_CARD_EXPIRED: Payment card has expired - Maps to status_code 2907<br>* EMAID_NOT_CREATED: EMAID not created - Maps to status_code 2908<br>* PAYMENT_FAILED: Account in blocked state due to payment collection failure - Maps to status_code 2910<br><br>The field is undefined: No specific reason (returned with status_code 1000 when account_state is ACTIVE, or 2902 when PENDING) |
| `products` | [`Array[Product]`](../../doc/models/product.md) | Required | - |
| `benefits` | [`Array[Benefit]`](../../doc/models/benefit.md) | Optional | - |
| `emaids` | [`Array[Emaid]`](../../doc/models/emaid.md) | Optional | - |
| `created_at` | `DateTime` | Required | Timestamp when the account was created. |
| `updated_at` | `DateTime` | Required | Timestamp when the account was last updated. In initial account creation, same as created_at. |

## Example

```ruby
account_details2 = AccountDetails2.new(
  'account_id8',
  AccountStateEnum::BLOCKED,
  [
    Product.new(
      'ionna-premium',
      'IONNA Premium',
      'ChargingNetwork',
      DateTimeHelper.from_rfc3339('2026-01-01T00:00:00Z'),
      10,
      DateTimeHelper.from_rfc3339('2026-12-31T00:00:00Z'),
      DateTimeHelper.from_rfc3339('2026-12-31T00:00:00Z'),
      50,
      'USD',
      SubscriptionRenewalCadenceEnum::NO_RENEWAL
    )
  ],
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
  AccountStateReasonEnum::PAYMENT_FAILED,
  [
    Benefit.new(
      'benefit_id6',
      'benefit_type4',
      'benefit_unit6',
      'name4',
      128,
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
      'currency4',
      [
        'cpos_included8',
        'cpos_included9'
      ],
      [
        'cpos_excluded2',
        'cpos_excluded1',
        'cpos_excluded0'
      ],
      115.72,
      51.92
    ),
    Benefit.new(
      'benefit_id6',
      'benefit_type4',
      'benefit_unit6',
      'name4',
      128,
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
      'currency4',
      [
        'cpos_included8',
        'cpos_included9'
      ],
      [
        'cpos_excluded2',
        'cpos_excluded1',
        'cpos_excluded0'
      ],
      115.72,
      51.92
    )
  ],
  [
    Emaid.new(
      'emaid0',
      TypeOfEmaidEnum::APP,
      Status2Enum::ACTIVE,
      'vin4',
      'pcid8',
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z')
    ),
    Emaid.new(
      'emaid0',
      TypeOfEmaidEnum::APP,
      Status2Enum::ACTIVE,
      'vin4',
      'pcid8',
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z')
    ),
    Emaid.new(
      'emaid0',
      TypeOfEmaidEnum::APP,
      Status2Enum::ACTIVE,
      'vin4',
      'pcid8',
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z')
    )
  ]
)
```

