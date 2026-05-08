from locust import HttpUser, task, between
import random

class TimelineUser(HttpUser):
    wait_time = between(1, 2)

    def on_start(self):
        batch = random.randint(1, 50)
        num = random.randint(1, 20)
        self.username = f"conc{batch}{num}"

    @task
    def get_timeline(self):
        self.client.get(f"/api/timeline?user={self.username}&limit=20")
