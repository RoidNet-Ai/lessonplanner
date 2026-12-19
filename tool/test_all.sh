#!/bin/bash
# The whole suite in one command: the unit and route tests first, then the
# capture tests in batches small enough that the compiler survives them.
set -u
cd "$(dirname "$0")/.." || exit 1
fail=0
echo "== unit and route tests"
flutter test || fail=1
shots=(test/*_shots_test.dart test/seat_cards_export_test.dart)
echo "== capture tests, ${#shots[@]} files in batches of 4"
for ((i = 0; i < ${#shots[@]}; i += 4)); do
  batch=("${shots[@]:i:4}")
  echo "-- ${batch[*]}"
  flutter test --run-skipped "${batch[@]}" || fail=1
done
if [ $fail -ne 0 ]; then
  echo "SUITE FAILED"
else
  echo "SUITE GREEN"
fi
exit $fail
