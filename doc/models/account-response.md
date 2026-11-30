
# Account Response

## Structure

`AccountResponse`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `status_code` | `Integer` | Required | OCPI status code, 1000 for success. |
| `status_message` | `String` | Optional | An optional status message which may help when debugging. |
| `timestamp` | `DateTime` | Required | The time this message was generated. |
| `data` | [`AccountDetails2`](../../doc/models/account-details-2.md) | Optional | Response data object or list of objects. |

## Example

```ruby
account_response = AccountResponse.new(
  1000,
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
  'status_message6',
  AccountDetails2.new(
    'account_id2',
    AccountStateEnum::PENDING,
    [
      Product.new(
        'service_product_id4',
        'service_name8',
        'service_provider_name0',
        DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
        166.88,
        DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
        DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
        35.3,
        'currency8',
        SubscriptionRenewalCadenceEnum::QUARTERLY
      )
    ],
    DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
    DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
    AccountStateReasonEnum::USER_PENDING_DELETION,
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
      )
    ]
  )
)
```

