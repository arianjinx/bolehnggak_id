# Deviations

The site is archived and no longer builds, so these parts of the owner's repository standard do not apply.

- `GOAL.md` and `scripts/score`: there is no goal to climb.
- `scripts/verify.sh` runs no build, test or advisory scan. `yarn.lock` holds the 2020 packages, which have known advisories and are never installed or deployed. `.agents/setup` installs no packages for the same reason.
