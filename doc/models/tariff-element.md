
# Tariff Element

A Tariff Element is a group of Price Components that share a set of restrictions under
which they apply. That the Price Components share the same restrictions does not mean that
at any time, they either all apply or all do not apply. Applicable Price Components are
looked up separately for each dimension.

## Structure

`TariffElement`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `price_components` | [`Array[PriceComponent]`](../../doc/models/price-component.md) | Required | List of Price Components that each describe how a certain dimension is priced.<br><br>**Constraints**: *Minimum Items*: `1` |
| `restrictions` | [`TariffRestrictions`](../../doc/models/tariff-restrictions.md) | Optional | A TariffRestrictions object describes if and when a Tariff Element becomes active or<br>inactive during a Charging Session. These restrictions are not to be interpreted as making<br>the Tariff Element applicable or not applicable for the entire Charging Session. When more<br>than one restriction is set, they are to be treated as a logical AND. |

## Example

```ruby
tariff_element = TariffElement.new(
  [
    PriceComponent.new(
      TariffDimensionTypeEnum::CONGESTION_TIME,
      107.9,
      52,
      186.46
    )
  ],
  TariffRestrictions.new(
    'start_time2',
    'end_time6',
    'start_date2',
    'end_date4',
    49.54,
    nil,
    nil,
    nil,
    nil,
    nil,
    nil,
    nil,
    [],
    envrr,
    envrr
  )
)
```

