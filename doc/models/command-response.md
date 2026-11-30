
# Command Response

The CommandResponse object is sent in the HTTP response body.
It contains the direct response from the CPO, not the response from the Charge Point.

## Structure

`CommandResponse`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `result` | [`CommandResponseTypeEnum`](../../doc/models/command-response-type-enum.md) | Required | Response to the command request from the eMSP to the CPO. |
| `timeout` | `Integer` | Required | Timeout for this command in seconds. When the Result is not received within this timeout, the eMSP can assume that the message might never be sent. |
| `message` | [`Array[DisplayText]`](../../doc/models/display-text.md) | Optional | Human-readable description of the result (if one can be provided), multiple languages can be provided. |

## Example

```ruby
command_response = CommandResponse.new(
  CommandResponseTypeEnum::NOT_SUPPORTED,
  168,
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

