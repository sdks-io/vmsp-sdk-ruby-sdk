
# Benefit

## Structure

`Benefit`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `benefit_id` | `String` | Required | Unique identifier for the benefit. |
| `benefit_type` | `String` | Required, Constant | Type of benefit.<br><br>**Value**: `'WALLET'` |
| `benefit_unit` | `String` | Required, Constant | Unit of the benefit.<br><br>**Value**: `'CREDIT'` |
| `name` | `String` | Required | Name of the benefit. |
| `currency` | `String` | Optional | Currency code, ISO4217. |
| `priority` | `Integer` | Required | Priority level of the benefit. |
| `cpos_included` | `Array[String]` | Optional | List of CPO IDs that are included for this benefit. If specified, only these CPOs are eligible. If not specified along with cpos_excluded, all CPOs are included. |
| `cpos_excluded` | `Array[String]` | Optional | List of CPO IDs that are excluded from this benefit. If specified, all CPOs except these are eligible. |
| `initial_value` | `Float` | Optional | Initial credit value assigned to the benefit, if applicable. |
| `remaining_value` | `Float` | Optional | Remaining credit value associated with the benefit, reflecting what is left for the customer to use. |
| `activated_on` | `DateTime` | Required | Date when the benefit was activated for the customer in ISO 8601 format. |
| `expires_on` | `DateTime` | Required | Expiration date of the benefit, indicating until when it remains valid in ISO 8601 format. |

## Example

```ruby
benefit = Benefit.new(
  'ionna-wallet',
  'WALLET',
  'CREDIT',
  'IONNA wallet',
  1,
  DateTimeHelper.from_rfc3339('2026-01-01T00:00:00Z'),
  DateTimeHelper.from_rfc3339('2026-12-31T00:00:00Z'),
  'USD',
  [
    'ION'
  ],
  [
    'TSL'
  ],
  300,
  250
)
```

