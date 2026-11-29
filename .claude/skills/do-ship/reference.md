# Project extension: do-ship (diskPerformanceAnalyzer)

## Add after Step 5 (tag pushed) - release fallback

Releasing = push the channel tag (`alpha/vX.Y.Z`, `beta/vX.Y.Z`, `stable/vX.Y.Z`). `.github/workflows/release.yml`
builds on GitHub-hosted runners and publishes into this repo's Releases via release-kit (alpha/beta = prerelease).

After pushing the tag, check `gh run list --workflow Release --limit 1`. Run the local fallback instead of waiting when:
- the run is not `in_progress` within 10 minutes of the tag push (no Actions minutes / queued forever),
- the run failed with a billing / quota / "account is locked" message, or for an infrastructure reason and a re-run does not start.

```powershell
pwsh scripts/release-local.ps1 -Tag alpha/vX.Y.Z -KitPath P:\Projects\release-kit
```

Idempotent after a half-finished workflow. A genuine build/test failure is not a reason to go local: fix the code.
Never republish a published version (immutable releases): bump the version.
