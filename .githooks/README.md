# Leak guard

These hooks block commits and pushes that contain personal or machine-specific data. `pre-commit` scans the staged diff. `pre-push` scans every commit the push sends, including its message, so commits made with `--no-verify` are still caught.

Each finding prints only its rule and location. A `credential` finding names only the staged changes or the pushed ref. To find the file and line, rerun the scan with `--verbose`: `gitleaks git --pre-commit --staged --redact --verbose` before a commit, or `gitleaks git --redact --verbose "--log-opts=<branch> --not --remotes=<remote>"` before a push.

| Rule | Blocks |
| --- | --- |
| `profile-path` | User profile paths on Windows, macOS, and Linux |
| `drive-path` | Any drive-rooted path |
| `email` | Email addresses, except `noreply` addresses |
| `identity` | The current username, computer name, git `user.name` and each word in it, and `user.email`, in any case, skipping values shorter than three characters |
| `denylist` | Terms from your private denylist file, in any case |
| `credential` | Secrets, through [gitleaks](https://github.com/gitleaks/gitleaks) |

## Setup

The guard needs [PowerShell 7](https://github.com/PowerShell/PowerShell) (`pwsh`) and [gitleaks](https://github.com/gitleaks/gitleaks) on `PATH`. While `gitleaks` or the denylist is missing, it blocks every commit and push.

Keep the denylist and allowlist files outside the repository, and give `git config` an absolute path or one that starts with `~/`. Then run these once in each clone.

```sh
git config core.hooksPath .githooks
git config --local leakguard.denylist <path>
```

The denylist file holds one term per line. The guard skips blank lines and lines starting with `#`.

Optionally, point `leakguard.allowlist` at a file of exact strings that may appear, such as your public handle. The guard removes each one (case-sensitive) from a line before the `identity` and `denylist` rules test it, so the same term elsewhere still blocks. It uses the denylist's file format, and a configured allowlist file that is missing blocks every commit and push.

```sh
git config --local leakguard.allowlist <path>
```
