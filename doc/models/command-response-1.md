
# Command Response 1

Response data object or list of objects.

## Structure

`CommandResponse1`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `result` | [`CommandResponseTypeEnum`](../../doc/models/command-response-type-enum.md) | Required | Response to the command request from the eMSP to the CPO. |
| `timeout` | `Integer` | Required | Timeout for this command in seconds. When the Result is not received within this timeout, the eMSP can assume that the message might never be sent. |
| `message` | [`Array[DisplayText]`](../../doc/models/display-text.md) | Optional | Human-readable description of the result (if one can be provided), multiple languages can be provided. |

## Example

```ruby
command_response1 = CommandResponse1.new(
  CommandResponseTypeEnum::ACCEPTED,
  42,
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
```

