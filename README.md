<p align="center">
  <img src=".github/assets/gripper.png" alt="gripper" width="224">
</p>

<p align="center"><strong>Rent cloud GPUs from your terminal.</strong></p>

## Install with Homebrew

```sh
brew tap artinnok/gripper https://github.com/artinnok/gripper.git

brew install artinnok/gripper/gripper
```

## First run

```sh
gripper
```

Enter your provider’s API key and choose an SSH key.

- Press `a` to rent a GPU and set its time limit. Gripper deletes expired GPUs while open and on startup.
- Press `s` to connect over SSH.

## Supported providers

| Provider | API key settings |
| --- | --- |
| Runpod | [Credentials](https://console.runpod.io/user/credentials) |
| Vast.ai | [Manage keys](https://cloud.vast.ai/manage-keys/) |
| Lambda Cloud | [API keys](https://cloud.lambda.com/user/api-keys) |
