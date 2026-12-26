# Direct migration checklist

1. Verify host identity, available RAM and disk, Docker version, existing container health and a free loopback port. Do not alter another application.
2. Inventory the source containers, exact image digests, mounted data, configuration, encrypted credentials, execution history, schedules, queue IDs, helpers and reporting bridge. Keep the inventory private.
3. Prepare an independent Compose project, data directory, network and loopback-only port. Pin the actual source image digests. Avoid sharing data volumes or credentials with other n8n instances.
4. Create a consistent SQLite snapshot (not a raw live database copy); preserve the original encryption key for the migrated n8n credentials. Transfer directly over authenticated SSH to the intended private server. Verify cryptographic hashes.
5. Validate a separate restored copy with all schedules and external actions disabled. Check workflows, credential availability without displaying values, queue IDs, search/helper health and reporting data. Verify any integration with a separate application through its authorized interface.
6. After all checks pass, quiesce the source; transfer and verify the final consistent state. Stop only source Radar. Start only destination Radar after checking duplicate-prevention and existing service health.
7. Verify scheduled activity, actual receipts and reporting. Never claim business actions without same-ID proof.
8. If validation fails, stop destination Radar and restore source operation without deleting either copy. Do not retry external sends or publications.

Never store operational records, raw logs, secret values, real workflow exports or database backups in this public repository.
