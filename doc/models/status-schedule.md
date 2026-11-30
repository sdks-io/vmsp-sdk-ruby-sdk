
# Status Schedule

This type is used to schedule status periods in the future. The eMSP can provide this information to the EV user for trip planning purposes. A period MAY have no end.

## Structure

`StatusSchedule`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `period_begin` | `DateTime` | Required | Begin of the scheduled period. |
| `period_end` | `DateTime` | Optional | End of the scheduled period, if known. |
| `status` | [`StatusEnum`](../../doc/models/status-enum.md) | Required | The status of an EVSE. |

## Example

```ruby
status_schedule = StatusSchedule.new(
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
  StatusEnum::RESERVED,
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z')
)
```

