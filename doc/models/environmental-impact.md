
# Environmental Impact

Amount of waste produced/emitted per kWh.

## Structure

`EnvironmentalImpact`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `category` | [`EnvironmentalImpactCategoryEnum`](../../doc/models/environmental-impact-category-enum.md) | Required | Categories of environmental impact values. |
| `amount` | `Float` | Required | Amount of this portion in g/kWh. |

## Example

```ruby
environmental_impact = EnvironmentalImpact.new(
  EnvironmentalImpactCategoryEnum::NUCLEAR_WASTE,
  248.52
)
```

