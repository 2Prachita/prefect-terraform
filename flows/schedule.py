from prefect import flow

@flow()
def schedule_flow():
    print(f"Scheduled Demo")


if __name__ == "__main__":
    schedule_flow()