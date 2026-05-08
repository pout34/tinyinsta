#!/bin/bash
APP="https://devcloudtinyinstagram.ew.r.appspot.com"

echo "PARAM,AVG_TIME,RUN,FAILED,NB_INSTANCES" > out/conc.csv

for USERS in 1 10 20 50 100 1000; do
  for RUN in 1 2 3; do
    echo "Test: $USERS users simultanés, run $RUN..."

    locust -f locustfile.py \
      --headless \
      --host $APP \
      --users $USERS \
      --spawn-rate $USERS \
      --run-time 4m \
      --csv out/tmp \
      --only-summary 2>/dev/null

    AVG=$(grep "Aggregated" out/tmp_stats.csv | awk -F',' '{print $6}')
    FAILED=$(grep "Aggregated" out/tmp_stats.csv | awk -F',' '{print $4}')
    INSTANCES=$(gcloud app instances list 2>/dev/null | tail -n +2 | wc -l)

    echo "$USERS,$AVG,$RUN,$FAILED,$INSTANCES" >> out/conc.csv
    echo "  → AVG=${AVG}ms, FAILED=${FAILED}, INSTANCES=${INSTANCES}"
    sleep 10
  done
done
echo "Done!"
