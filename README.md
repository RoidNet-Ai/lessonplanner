# Teacher Kit lives in RoidNet-Ai/attendance

Superseded by the merge on 2026-12-19, and marked here on 2026-12-21.

The week plan, the seating and the marking are one app: **Teacher Kit: Plan, Seat, Mark**, package `com.roidnet.attendance`, in
https://github.com/RoidNet-Ai/attendance.

This repository still holds a full copy of that app under `com.roidnet.lessonplanner`. Two packages carrying one app is two
listings waiting to happen, so this one must not be built:

- `.github/workflows/android_release.yml.disabled` was the release build, and it is disabled by its extension.
- `codemagic.yaml.disabled` was the Codemagic configuration, disabled the same way.
- `check.yml` and `tests-intact.yml` still run. They test, they publish nothing.

The code stays as the record of the merge; the canonical tree is attendance. His note on 19 December said to merge this app into
the one he numbered 23 on the review page, which is attendance.
