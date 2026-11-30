
# Price Limit

Price limit with before and after taxes values.

## Structure

`PriceLimit`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `before_taxes` | `Float` | Required | Price/Cost excluding taxes. |
| `after_taxes` | `Float` | Optional | Price/Cost including taxes. |

## Example

```ruby
price_limit = PriceLimit.new(
  2.16,
  148.78
)
```

