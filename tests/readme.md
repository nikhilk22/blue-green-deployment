| Section                                | Purpose                            |
| -------------------------------------- | ---------------------------------- |
| `#!/usr/bin/env bash`                  | Runs script with bash              |
| `set -e`                               | Stop pipeline if any command fails |
| `BASE_URL=${1:-http://localhost:3000}` | Flexible URL argument              |
| `/health check`                        | Verify service is up               |
| `/api/greet check`                     | Verify service works correctly     |
| `exit 1` on failure                    | Signals CI/CD to rollback          |
| `echo "Smoke tests passed"`            | Signals deployment is safe         |
 
