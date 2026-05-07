from prefect import flow


@flow(name="Step1Flow")
def step1_flow():
    print("Step 1 executed")


if __name__ == "__main__":
    step1_flow()