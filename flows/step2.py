from prefect import flow


@flow(name="Step2Flow")
def step2_flow():
    print("Step 2 executed")


if __name__ == "__main__":
    step2_flow()