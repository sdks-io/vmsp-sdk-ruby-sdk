
# Energy Source

Key-value pairs (enum + percentage) of energy sources. All given values of all categories should add up to 100 percent.

## Structure

`EnergySource`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `source` | [`EnergySourceCategoryEnum`](../../doc/models/energy-source-category-enum.md) | Required | Categories of energy sources. |
| `percentage` | `Float` | Required | Percentage of this source (0-100) in the mix. |

## Example

```ruby
energy_source = EnergySource.new(
  EnergySourceCategoryEnum::NUCLEAR,
  230.94
)
```

