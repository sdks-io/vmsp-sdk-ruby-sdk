
# Exceptional Period

Specifies one exceptional period for opening or access hours.

## Structure

`ExceptionalPeriod`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `period_begin` | `DateTime` | Required | Begin of the exception. In UTC, time_zone field of the Location can be used to convert to local time. |
| `period_end` | `DateTime` | Required | End of the exception. In UTC, time_zone field of the Location can be used to convert to local time. |

## Example

```ruby
exceptional_period = ExceptionalPeriod.new(
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z')
)
```

