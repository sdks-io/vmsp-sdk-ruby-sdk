
# Add on Fee

## Structure

`AddOnFee`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `name` | [`ChargeTypeEnum`](../../doc/models/charge-type-enum.md) | Optional | - |
| `description` | `String` | Optional | Description of the add-on fee |
| `amount` | `Float` | Optional | Amount of the add-on fee |
| `fee_charged` | `Float` | Optional | Fee charged |
| `type` | [`AddOnFeeTypeEnum`](../../doc/models/add-on-fee-type-enum.md) | Optional | - |

## Example

```ruby
add_on_fee = AddOnFee.new(
  ChargeTypeEnum::TAX,
  'description6',
  251.98,
  35.08,
  AddOnFeeTypeEnum::HOURLY
)
```

