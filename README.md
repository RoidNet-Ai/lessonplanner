> **Superseded.** This app's screens now live in **Teacher Kit: Plan, Seat, Mark**
> in the `attendance` repo (`RoidNet-Ai/attendance`, package `com.roidnet.attendance`):
> the plan, the seating grid and the marking grid are parts of that one app, over
> one roster. This repo is kept exactly as it was and nothing here is published.

# Teacher Kit: Plan, Seat, Mark

The week plan, the seating and the marking, in one place

Plan a unit as lessons with an objective each, seat a class on a grid that warns before you print, and mark against criteria with weights. One home shows the day, and each of the three tools works on its own records. No account, no server, no analytics.

- Package: `com.roidnet.lessonplanner`
- Repo: `lessonplanner`
- Ads and purchases are wired but inert until their ids exist: an empty id
  means no ad is requested and billing stays unconfigured.

## Build

```
flutter pub get
flutter analyze
flutter test
```
