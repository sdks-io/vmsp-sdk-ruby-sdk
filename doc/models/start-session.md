
# Start Session

The eMSP provides a Token that has to be used by the Charge Point.

## Structure

`StartSession`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `response_url` | `String` | Required | URL that the CommandResult POST should be sent to. This URL might contain a unique ID to be able to distinguish between StartSession requests. |
| `token` | [`StartSessionToken`](../../doc/models/start-session-token.md) | Required | The Token object describes the token information of an eMSP. CPOs can use this to build<br>a cache of known Tokens. When a request to authorize comes from a Charge Point, the CPO<br>can check against this cache to know to which eMSP they can later send a CDR. |
| `location_id` | `String` | Required | Location.id of the Location (belonging to the CPO this request is sent to) on which a session is to be started.<br><br>**Constraints**: *Maximum Length*: `64` |
| `evse_uid` | `String` | Required | EVSE.uid of the EVSE of this Location on which a session is to be started.<br><br>**Constraints**: *Maximum Length*: `36` |
| `connector_id` | `String` | Optional | Optional Connector.id of the Connector of the EVSE on which a session is to be started. This field is required when the capability START_SESSION_CONNECTOR_REQUIRED is set on the EVSE.<br><br>**Constraints**: *Maximum Length*: `36` |

## Example

```ruby
start_session = StartSession.new(
  'response_url2',
  StartSessionToken.new(
    'contract_id4'
  ),
  'location_id6',
  'evse_uid4',
  'connector_id8'
)
```

