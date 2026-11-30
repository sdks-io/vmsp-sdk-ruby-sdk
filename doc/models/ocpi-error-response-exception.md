
# OCPI Error Response Exception

## Structure

`OCPIErrorResponseException`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `data` | `Object` | Optional | Optional additional error information.<br>Content is not strictly defined by OCPI and may be null. |
| `status_code` | `Integer` | Optional | OCPI status code.<br>Any value other than 1000 indicates an error. |
| `status_message` | `String` | Optional | Human-readable description of the error. |
| `timestamp` | `DateTime` | Optional | Timestamp when the error occurred. |

## Example

```ruby
begin
  # make the API call
rescue OCPIErrorResponseException => e
  puts "Caught OCPIErrorResponseException: #{e.message}"
end
```

