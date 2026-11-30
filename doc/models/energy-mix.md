
# Energy Mix

This type is used to specify the energy mix and environmental impact of the supplied energy at a location or in a tariff.

## Structure

`EnergyMix`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `is_green_energy` | `TrueClass \| FalseClass` | Required | True if 100% from regenerative sources. (CO2 and nuclear waste is zero) |
| `energy_sources` | [`Array[EnergySource]`](../../doc/models/energy-source.md) | Optional | Key-value pairs (enum + percentage) of energy sources of this location's tariff. |
| `environ_impact` | [`Array[EnvironmentalImpact]`](../../doc/models/environmental-impact.md) | Optional | Key-value pairs (enum + percentage) of nuclear waste and CO2 exhaust of this location's tariff. |
| `supplier_name` | `String` | Optional | Name of the energy supplier, delivering the energy for this location or tariff.<br><br>**Constraints**: *Maximum Length*: `64` |
| `energy_product_name` | `String` | Optional | Name of the energy supplier's product/tariff plan used at this location.<br><br>**Constraints**: *Maximum Length*: `64` |

## Example

```ruby
energy_mix = EnergyMix.new(
  false,
  [
    EnergySource.new(
      EnergySourceCategoryEnum::COAL,
      123.6
    )
  ],
  [
    EnvironmentalImpact.new(
      EnvironmentalImpactCategoryEnum::NUCLEAR_WASTE,
      199.06
    )
  ],
  'supplier_name8',
  'energy_product_name2'
)
```

