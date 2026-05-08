#!/bin/bash
APP="https://devcloudtinyinstagram.ew.r.appspot.com"

for RUN in 1 2 3; do
  echo "Test: 1000 users simultanés, run $RUN..."

  locust -f locustfile.py \
    --headless \
    --host $APP \
    --users 1000 \
    --spawn-rate 100 \
    --run-time 30s \
    --csv out/tmp \
    --only-summary 2>/dev/null

  AVG=$(grep "Aggregated" out/tmp_stats.csv | awk -F',' '{print $6}')
  FAILED=$(grep "Aggregated" out/tmp_stats.csv | awk -F',' '{print $4}')
  INSTANCES=$(gcloud app instances list 2>/dev/null | tail -n +2 | wc -l)

  echo "1000,$AVG,$RUN,$FAILED,$INSTANCES" >> out/conc.csv
  echo "  → AVG=${AVG}ms, FAILED=${FAILED}, INSTANCES=${INSTANCES}"
  sleep 5
done
echo "Done!"
