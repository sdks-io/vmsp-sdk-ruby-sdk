
# Accounts OCPI Error Response Exception

## Structure

`AccountsOCPIErrorResponseException`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `data` | `Object` | Optional | - |
| `status_code` | `Integer` | Optional | - |
| `status_message` | `String` | Optional | - |
| `timestamp` | `DateTime` | Optional | - |

## Example

```ruby
begin
  # make the API call
rescue AccountsOCPIErrorResponseException => e
  puts "Caught AccountsOCPIErrorResponseException: #{e.message}"
end
```

