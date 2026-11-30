
# Charging Period

A Charging Period consists of a start timestamp and a list of possible values that influence
this period, for example: amount of energy charged this period, maximum current during this
period etc.

## Structure

`ChargingPeriod`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `start_date_time` | `DateTime` | Required | Start timestamp of the charging period. A period ends when the next period starts. The last period ends when the session ends. |
| `dimensions` | [`Array[CdrDimension]`](../../doc/models/cdr-dimension.md) | Required | List of relevant values for this charging period.<br><br>**Constraints**: *Minimum Items*: `1` |
| `tariff_id` | `String` | Optional | Unique identifier of the Tariff that is relevant for this Charging Period. If not provided, no Tariff is relevant during this period.<br><br>**Constraints**: *Maximum Length*: `64` |

## Example

```ruby
charging_period = ChargingPeriod.new(
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
  [
    CdrDimension.new(
      CdrDimensionTypeEnum::MAX_POWER,
      148.9
    )
  ],
  'tariff_id0'
)
```

