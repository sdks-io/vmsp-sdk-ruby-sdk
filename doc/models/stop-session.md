
# Stop Session

Object to stop an ongoing session.

## Structure

`StopSession`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `response_url` | `String` | Required | URL that the CommandResult POST should be sent to. This URL might contain a unique ID to be able to distinguish between StopSession requests. |
| `session_id` | `String` | Required | Session.id of the Session that is requested to be stopped.<br><br>**Constraints**: *Maximum Length*: `36` |

## Example

```ruby
stop_session = StopSession.new(
  'response_url0',
  'session_id2'
)
```

