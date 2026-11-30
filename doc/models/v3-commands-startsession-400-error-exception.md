
# V3 Commands STARTSESSION 400 Error Exception

## Structure

`V3CommandsSTARTSESSION400ErrorException`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `status_code` | `Integer` | Required | OCPI status code, 1000 for success. |
| `status_message` | `String` | Optional | An optional status message which may help when debugging. |
| `timestamp` | `DateTime` | Required | The time this message was generated. |
| `data` | `Object` | Optional | Response data object or list of objects. |

## Example

```ruby
begin
  # make the API call
rescue V3CommandsSTARTSESSION400ErrorException => e
  puts "Caught V3CommandsSTARTSESSION400ErrorException: #{e.message}"
end
```

