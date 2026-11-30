
# Command Result

Result of the command request as sent by the Charge Point to the CPO,
forwarded to the eMSP.

## Structure

`CommandResult`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `result` | [`CommandResultTypeEnum`](../../doc/models/command-result-type-enum.md) | Required | Result of the command that was sent to the Charge Point. |
| `message` | [`Array[DisplayText]`](../../doc/models/display-text.md) | Optional | Human-readable description of the reason (if one can be provided), multiple languages can be provided. |

## Example

```ruby
command_result = CommandResult.new(
  CommandResultTypeEnum::EVSE_INOPERATIVE,
  [
    DisplayText.new(
      'language2',
      'text0'
    )
  ]
)
```

