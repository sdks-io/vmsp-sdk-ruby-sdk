
# Tax Amount

Tax information for a price component.

## Structure

`TaxAmount`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `name` | `String` | Required | A description of the tax. In countries where a tax name is required like Canada this can be something like "QST". In countries where this is not required, this can be something more generic like "VAT" or "General Sales Tax". |
| `account_number` | `String` | Optional | Tax Account Number of the business entity remitting these taxes. Optional as this is not required in all countries. |
| `percentage` | `Float` | Optional | Tax percentage. Optional as this is not required in all countries. |
| `amount` | `Float` | Required | The amount of money of this tax that is due. |

## Example

```ruby
tax_amount = TaxAmount.new(
  'name6',
  140.98,
  'account_number6',
  201.94
)
```

