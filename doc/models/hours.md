
# Hours

Opening and access hours of the location.

## Structure

`Hours`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `twentyfourseven` | `TrueClass \| FalseClass` | Required | True to represent 24 hours a day and 7 days a week, except the given exceptions. |
| `regular_hours` | [`Array[RegularHours]`](../../doc/models/regular-hours.md) | Optional | Regular hours, weekday-based. Only to be used if twentyfourseven=false, then this field needs to contain at least one RegularHours object. |
| `exceptional_openings` | [`Array[ExceptionalPeriod]`](../../doc/models/exceptional-period.md) | Optional | Exceptions for specified calendar dates, time-range based. Periods the station is operating/accessible. Additional to regular_hours. May overlap regular rules. |
| `exceptional_closings` | [`Array[ExceptionalPeriod]`](../../doc/models/exceptional-period.md) | Optional | Exceptions for specified calendar dates, time-range based. Periods the station is not operating/accessible. Overwriting regular_hours and exceptional_openings. |

## Example

```ruby
hours = Hours.new(
  false,
  [
    RegularHours.new(
      7,
      'period_begin4',
      'period_end4'
    ),
    RegularHours.new(
      7,
      'period_begin4',
      'period_end4'
    ),
    RegularHours.new(
      7,
      'period_begin4',
      'period_end4'
    )
  ],
  [
    ExceptionalPeriod.new(
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z')
    )
  ],
  [
    ExceptionalPeriod.new(
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z')
    ),
    ExceptionalPeriod.new(
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z')
    ),
    ExceptionalPeriod.new(
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z')
    )
  ]
)
```

