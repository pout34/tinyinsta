#!/bin/bash
APP="https://devcloudtinyinstagram.ew.r.appspot.com"

echo "PARAM,AVG_TIME,RUN,FAILED,NB_INSTANCES" > out/fanout.csv

for FOLLOWERS in 20 40 60; do
  cat > locustfile_tmp.py << LOCUST
from locust import HttpUser, task, between
import random

class TimelineUser(HttpUser):
    wait_time = between(1, 2)

    @task
    def get_timeline(self):
        user = f"fan${FOLLOWERS}{random.randint(1, 10)}"
        self.client.get(f"/api/timeline?user={user}&limit=20")
LOCUST

  for RUN in 1 2 3; do
    echo "Test: $FOLLOWERS followers, run $RUN..."

    locust -f locustfile_tmp.py \
      --headless \
      --host $APP \
      --users 50 \
      --spawn-rate 50 \
      --run-time 30s \
      --csv out/tmp \
      --only-summary 2>/dev/null

    AVG=$(grep "Aggregated" out/tmp_stats.csv | awk -F',' '{print $6}')
    FAILED=$(grep "Aggregated" out/tmp_stats.csv | awk -F',' '{print $4}')
    INSTANCES=$(gcloud app instances list 2>/dev/null | tail -n +2 | wc -l)

    echo "$FOLLOWERS,$AVG,$RUN,$FAILED,$INSTANCES" >> out/fanout.csv
    echo "  → AVG=${AVG}ms, FAILED=${FAILED}, INSTANCES=${INSTANCES}"
    sleep 5
  done
done
echo "Done!"
