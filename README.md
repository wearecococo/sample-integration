# SQL Jobs

Skeleton integration that fetches jobs from a SQL database. The calling stack
owns the SQL device and its credentials; the module owns the integration, its
release, the service account it runs as with its policy, and the installed
instance, which it binds to the device as `db`.

```hcl
module "sql_jobs" {
  source = "../../modules/sql-jobs"
  inputs = {
    device_id = device.erp_db.id   # a device with an outbound SQL protocol
    bot_email = var.integration_bot_email
  }
}
```

Inputs: `device_id`, `bot_email` (required); `instance_name` (defaulted).
Outputs: `integration_id`, `definition_id`, `instance_id`, `service_account_id`.

## Fetching jobs

| Entry point | What it does |
| --- | --- |
| `fetch_jobs` action | Runs the job query on the bound device now and returns its columns and rows. |
| `fetch_jobs` timer | Runs the same query every 5 minutes. |

The query is a placeholder, `SELECT 1`, in `lua/libraries/jobs.lua`; it only
proves the device is reachable. Nothing is written to Cococo yet.

## Validation

```sh
cococo check --environment prod --offline .
cococo test --environment prod .
```
