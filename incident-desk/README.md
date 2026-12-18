# Incident Desk

Connect an existing monitor by emitting on-health with a service name
and either fail or ok. A form accepts the same inputs. State persists across
invocations. Each service gets its own consecutive failure count.

```sh
kaos plugin install incident-desk/manifest.scm
kaos plugin set incident-desk threshold 2
kaos plugin emit on-health api fail
kaos plugin emit on-health api fail
kaos plugin run incident-desk status api
kaos plugin run incident-desk investigate api
kaos plugin emit on-health api ok
kaos plugin actions incident-desk
```

By default the third failure opens an incident. Further failures stay quiet
until recovery. The first healthy check closes the incident and queues a
recovery linked to the first alert. Abraxas can inspect status and draft an
investigation. Each investigation request creates a separate run proposal.

Review requests in Plugins. The on-call connector uses KAOS_CONNECTOR_ON_CALL
for approved HTTPS messages. A reviewed investigation uses the Kaos app and
can incur model costs. An incident records local checks independently of
message delivery. Check whether the alert is still current before sending.
This example needs an external health-check producer.
