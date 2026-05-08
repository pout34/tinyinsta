from locust import HttpUser, task, between
import random

class TimelineUser(HttpUser):
    wait_time = between(1, 2)

    @task
    def get_timeline(self):
        user = f"fan60{random.randint(1, 10)}"
        self.client.get(f"/api/timeline?user={user}&limit=20")
