
# V3 Commands STARTSESSION Response

## Structure

`V3CommandsSTARTSESSIONResponse`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `status_code` | `Integer` | Required | OCPI status code, 1000 for success. |
| `status_message` | `String` | Optional | An optional status message which may help when debugging. |
| `timestamp` | `DateTime` | Required | The time this message was generated. |
| `data` | [`CommandResponse1`](../../doc/models/command-response-1.md) | Optional | Response data object or list of objects. |

## Example

```ruby
v3_commands_start_session_response = V3CommandsSTARTSESSIONResponse.new(
  1000,
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
  'status_message8',
  CommandResponse1.new(
    CommandResponseTypeEnum::ACCEPTED,
    58,
    [
      DisplayText.new(
        'language2',
        'text0'
      ),
      DisplayText.new(
        'language2',
        'text0'
      ),
      DisplayText.new(
        'language2',
        'text0'
      )
    ]
  )
)
```

