
# Price

Price information with tax details.

## Structure

`Price`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `before_taxes` | `Float` | Required | Price/Cost excluding taxes. |
| `taxes` | [`Array[TaxAmount]`](../../doc/models/tax-amount.md) | Optional | All taxes that are applicable to this price and relevant to the receiver of the Session or CDR. |

## Example

```ruby
price = Price.new(
  183.82,
  [
    TaxAmount.new(
      'name0',
      37.12,
      'account_number0',
      98.08
    ),
    TaxAmount.new(
      'name0',
      37.12,
      'account_number0',
      98.08
    )
  ]
)
```

